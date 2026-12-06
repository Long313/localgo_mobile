import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../l10n/l10n.dart';
import '../config/app_config.dart';
import '../storage/token_store.dart';
import 'api_exception.dart';

/// Decodes the `data` field of a successful response into a model.
typedef Decoder<T> = T Function(Object? data);

/// A page of a cursor-paginated list: `{ data: [...], meta: { nextCursor } }`.
class Paged<T> {
  const Paged({required this.items, required this.nextCursor});

  final List<T> items;
  final String? nextCursor;

  bool get hasMore => nextCursor != null;
}

/// The single entry point for HTTP calls. Feature repositories depend on this —
/// UI and state code must never use Dio directly.
///
/// - Unwraps the backend success envelope `{ "data": ... }`.
/// - Converts every failure into [ApiException].
/// - Attaches the access token and, on `401 TOKEN_EXPIRED`, refreshes it once
///   (single-flight across concurrent requests) and retries. If the refresh
///   fails the session is cleared from [TokenStore].
class ApiClient {
  ApiClient(this._dio, {TokenStore? tokenStore}) : _tokens = tokenStore {
    if (_tokens != null) {
      _dio.interceptors.add(
        InterceptorsWrapper(onRequest: _attachToken, onError: _refreshOn401),
      );
    }
  }

  factory ApiClient.create(AppConfig config, TokenStore tokens) => ApiClient(
    Dio(
      BaseOptions(
        baseUrl: config.apiBaseUrl,
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 20),
        headers: {'Accept': 'application/json'},
      ),
    ),
    tokenStore: tokens,
  );

  final Dio _dio;
  final TokenStore? _tokens;
  Future<AuthTokens?>? _refreshing;

  static const _retriedKey = 'localgo.retried';
  static const _skipAuthKey = 'localgo.skipAuth';

  Future<T> get<T>(
    String path, {
    Map<String, dynamic>? query,
    required Decoder<T> decode,
  }) => _send('GET', path, query: query, decode: decode);

  Future<T> post<T>(
    String path, {
    Object? body,
    required Decoder<T> decode,
    bool skipAuth = false,
  }) => _send('POST', path, body: body, decode: decode, skipAuth: skipAuth);

  Future<T> patch<T>(String path, {Object? body, required Decoder<T> decode}) =>
      _send('PATCH', path, body: body, decode: decode);

  Future<T> put<T>(String path, {Object? body, required Decoder<T> decode}) =>
      _send('PUT', path, body: body, decode: decode);

  /// PUT returning 204 No Content.
  Future<void> putNoContent(String path, {Object? body}) =>
      _send<void>('PUT', path, body: body, decode: (_) {});

  /// For endpoints returning 204 No Content.
  Future<void> postNoContent(
    String path, {
    Object? body,
    bool skipAuth = false,
  }) =>
      _send<void>('POST', path, body: body, decode: (_) {}, skipAuth: skipAuth);

  Future<void> delete(String path, {Object? body}) =>
      _send<void>('DELETE', path, body: body, decode: (_) {});

  /// DELETE that returns a body (e.g. unlike → new like count).
  Future<T> deleteWith<T>(String path, {required Decoder<T> decode}) =>
      _send('DELETE', path, decode: decode);

  /// Cursor-paginated GET.
  Future<Paged<T>> getPage<T>(
    String path, {
    Map<String, dynamic>? query,
    required T Function(Map<String, dynamic> json) item,
  }) async {
    final payload = await _raw('GET', path, query: query);
    final data = payload['data'];
    final meta = payload['meta'];
    if (data is! List || meta is! Map<String, dynamic>) {
      throw const ApiException(
        code: ApiException.invalidResponse,
        message: 'Could not read server response',
      );
    }
    return Paged(
      items: data.cast<Map<String, dynamic>>().map(item).toList(),
      nextCursor: meta['nextCursor'] as String?,
    );
  }

  /// Multipart upload of a single file under field name `file`.
  Future<T> upload<T>(
    String path, {
    required String filePath,
    required String filename,
    required Decoder<T> decode,
  }) {
    final form = FormData.fromMap({
      'file': MultipartFile.fromFileSync(filePath, filename: filename),
    });
    return _send('POST', path, body: form, decode: decode);
  }

  Future<T> _send<T>(
    String method,
    String path, {
    Map<String, dynamic>? query,
    Object? body,
    required Decoder<T> decode,
    bool skipAuth = false,
  }) async {
    final payload = await _raw(
      method,
      path,
      query: query,
      body: body,
      skipAuth: skipAuth,
    );
    if (payload.isEmpty) return decode(null); // 204
    try {
      return decode(payload['data']);
    } catch (_) {
      throw const ApiException(
        code: ApiException.invalidResponse,
        message: 'Could not read server response',
      );
    }
  }

  /// Returns the decoded JSON envelope (empty map for 204).
  Future<Map<String, dynamic>> _raw(
    String method,
    String path, {
    Map<String, dynamic>? query,
    Object? body,
    bool skipAuth = false,
  }) async {
    final Response<Object?> response;
    try {
      response = await _dio.request<Object?>(
        path,
        data: body,
        queryParameters: query,
        options: Options(method: method, extra: {_skipAuthKey: skipAuth}),
      );
    } on DioException catch (e) {
      throw _mapDioException(e);
    }
    final payload = response.data;
    if (payload == null || payload == '') return const {};
    if (payload is! Map<String, dynamic> || !payload.containsKey('data')) {
      throw ApiException.fromResponse(response.statusCode, payload);
    }
    return payload;
  }

  // ---------------------------------------------------------------- auth

  void _attachToken(RequestOptions options, RequestInterceptorHandler handler) {
    final token = _tokens?.current?.accessToken;
    // Server-made texts (notifications, emails) follow the app language.
    options.headers['Accept-Language'] = l10n.localeName;
    if (token != null && options.extra[_skipAuthKey] != true) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    handler.next(options);
  }

  Future<void> _refreshOn401(
    DioException error,
    ErrorInterceptorHandler handler,
  ) async {
    final options = error.requestOptions;
    final body = error.response?.data;
    final code = body is Map<String, dynamic> && body['error'] is Map
        ? (body['error'] as Map)['code']
        : null;
    final canRetry =
        error.response?.statusCode == 401 &&
        code == 'TOKEN_EXPIRED' &&
        options.extra[_retriedKey] != true &&
        options.extra[_skipAuthKey] != true &&
        _tokens?.current != null;
    if (!canRetry) return handler.next(error);

    final fresh = await (_refreshing ??= _refresh().whenComplete(
      () => _refreshing = null,
    ));
    if (fresh == null) return handler.next(error);

    options.extra[_retriedKey] = true;
    options.headers['Authorization'] = 'Bearer ${fresh.accessToken}';
    try {
      handler.resolve(await _dio.fetch<Object?>(options));
    } on DioException catch (e) {
      handler.next(e);
    }
  }

  /// Exchanges the refresh token. Network failures keep the session (user may
  /// be offline); an auth rejection clears it.
  Future<AuthTokens?> _refresh() async {
    final current = _tokens!.current;
    if (current == null) return null;
    try {
      final res = await _dio.post<Map<String, dynamic>>(
        '/auth/refresh',
        data: {'refreshToken': current.refreshToken},
        options: Options(extra: {_skipAuthKey: true, _retriedKey: true}),
      );
      final data = res.data!['data'] as Map<String, dynamic>;
      final tokens = AuthTokens(
        accessToken: data['accessToken'] as String,
        refreshToken: data['refreshToken'] as String,
      );
      await _tokens.save(tokens);
      return tokens;
    } on DioException catch (e) {
      final status = e.response?.statusCode;
      if (status == 401 || status == 403) await _tokens.clear();
      return null;
    }
  }

  ApiException _mapDioException(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.transformTimeout:
        return ApiException(
          code: ApiException.timeout,
          message: l10n.errTimeout,
        );
      case DioExceptionType.cancel:
        return const ApiException(
          code: ApiException.cancelled,
          message: 'Request cancelled',
        );
      case DioExceptionType.badResponse:
        return ApiException.fromResponse(
          e.response?.statusCode,
          e.response?.data,
        );
      case DioExceptionType.connectionError:
      case DioExceptionType.badCertificate:
      case DioExceptionType.unknown:
        return ApiException(
          code: ApiException.network,
          message: l10n.errNetwork,
        );
    }
  }
}

final apiClientProvider = Provider<ApiClient>(
  (ref) => ApiClient.create(
    ref.watch(appConfigProvider),
    ref.watch(tokenStoreProvider),
  ),
);
