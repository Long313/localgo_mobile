import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:localgo/core/network/api_client.dart';
import 'package:localgo/core/network/api_exception.dart';
import 'package:localgo/core/storage/token_store.dart';

import '../../helpers/fakes.dart';

/// Returns a canned response (or throws) without touching the network.
class _FakeAdapter implements HttpClientAdapter {
  _FakeAdapter({this.status = 200, this.body, this.error});

  final int status;
  final Object? body;
  final DioExceptionType? error;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    if (error != null) {
      throw DioException(requestOptions: options, type: error!);
    }
    return ResponseBody.fromString(
      body == null ? '' : jsonEncode(body),
      status,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

ApiClient _client(_FakeAdapter adapter) => ApiClient(
  Dio(BaseOptions(baseUrl: 'http://test/api/v1'))..httpClientAdapter = adapter,
);

void main() {
  test('unwraps the { data } envelope', () async {
    final client = _client(
      _FakeAdapter(
        body: {
          'data': {'status': 'ok'},
        },
      ),
    );
    final status = await client.get(
      '/health',
      decode: (data) => (data! as Map)['status'] as String,
    );
    expect(status, 'ok');
  });

  test('maps backend error envelope to ApiException', () async {
    final client = _client(
      _FakeAdapter(
        status: 400,
        body: {
          'error': {
            'statusCode': 400,
            'code': 'VALIDATION_ERROR',
            'message': 'Validation failed',
            'requestId': 'req-1',
            'details': [
              {
                'field': 'email',
                'messages': ['email must be an email'],
              },
            ],
          },
        },
      ),
    );
    await expectLater(
      client.post('/auth/register', body: {}, decode: (d) => d),
      throwsA(
        isA<ApiException>()
            .having((e) => e.statusCode, 'statusCode', 400)
            .having((e) => e.code, 'code', 'VALIDATION_ERROR')
            .having((e) => e.requestId, 'requestId', 'req-1')
            .having((e) => e.details.single.field, 'field', 'email'),
      ),
    );
  });

  test('maps connection failures to NETWORK_ERROR', () async {
    final client = _client(
      _FakeAdapter(error: DioExceptionType.connectionError),
    );
    await expectLater(
      client.get('/health', decode: (d) => d),
      throwsA(
        isA<ApiException>().having((e) => e.isNetwork, 'isNetwork', true),
      ),
    );
  });

  test('rejects success responses without an envelope', () async {
    final client = _client(_FakeAdapter(body: {'status': 'ok'}));
    await expectLater(
      client.get('/health', decode: (d) => d),
      throwsA(
        isA<ApiException>().having(
          (e) => e.code,
          'code',
          ApiException.invalidResponse,
        ),
      ),
    );
  });

  group('auth', () {
    // Responds per path; protected routes accept only the token "fresh".
    late int refreshCalls;
    late List<String?> seenAuth;

    _RoutingAdapter adapter({bool refreshOk = true}) => _RoutingAdapter((o) {
      if (o.path == '/auth/refresh') {
        refreshCalls++;
        return refreshOk
            ? (
                200,
                {
                  'data': {'accessToken': 'fresh', 'refreshToken': 'r2'},
                },
              )
            : (
                401,
                {
                  'error': {'code': 'REFRESH_TOKEN_REUSED', 'message': 'x'},
                },
              );
      }
      final auth = o.headers['Authorization'] as String?;
      seenAuth.add(auth);
      return auth == 'Bearer fresh'
          ? (200, {'data': 'ok'})
          : (
              401,
              {
                'error': {'code': 'TOKEN_EXPIRED', 'message': 'x'},
              },
            );
    });

    setUp(() {
      refreshCalls = 0;
      seenAuth = [];
    });

    test('refreshes once for concurrent 401s and retries', () async {
      final tokens = FakeTokenStore(
        const AuthTokens(accessToken: 'stale', refreshToken: 'r1'),
      );
      final client = ApiClient(
        Dio(BaseOptions(baseUrl: 'http://test'))..httpClientAdapter = adapter(),
        tokenStore: tokens,
      );
      final results = await Future.wait([
        client.get('/users/me', decode: (d) => d),
        client.get('/users/me', decode: (d) => d),
      ]);
      expect(results, ['ok', 'ok']);
      expect(refreshCalls, 1);
      expect(tokens.current?.refreshToken, 'r2');
      expect(seenAuth.where((a) => a == 'Bearer stale'), hasLength(2));
    });

    test('clears the session when refresh is rejected', () async {
      final tokens = FakeTokenStore(
        const AuthTokens(accessToken: 'stale', refreshToken: 'r1'),
      );
      final client = ApiClient(
        Dio(BaseOptions(baseUrl: 'http://test'))
          ..httpClientAdapter = adapter(refreshOk: false),
        tokenStore: tokens,
      );
      await expectLater(
        client.get('/users/me', decode: (d) => d),
        throwsA(isA<ApiException>().having((e) => e.statusCode, 'status', 401)),
      );
      expect(tokens.current, isNull);
    });

    test('does not attach the token to skipAuth requests', () async {
      final tokens = FakeTokenStore(
        const AuthTokens(accessToken: 'fresh', refreshToken: 'r1'),
      );
      final client = ApiClient(
        Dio(BaseOptions(baseUrl: 'http://test'))..httpClientAdapter = adapter(),
        tokenStore: tokens,
      );
      await expectLater(
        client.post('/auth/login', body: {}, decode: (d) => d, skipAuth: true),
        throwsA(isA<ApiException>()),
      );
      expect(seenAuth, [null]);
    });
  });

  test('getPage parses data + meta.nextCursor', () async {
    final client = _client(
      _FakeAdapter(
        body: {
          'data': [
            {'n': 1},
          ],
          'meta': {'nextCursor': 'abc', 'limit': 1},
        },
      ),
    );
    final page = await client.getPage('/places', item: (j) => j['n'] as int);
    expect(page.items, [1]);
    expect(page.nextCursor, 'abc');
    expect(page.hasMore, isTrue);
  });
}

class _RoutingAdapter implements HttpClientAdapter {
  _RoutingAdapter(this.route);

  final (int, Object) Function(RequestOptions) route;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    await Future<void>.delayed(Duration.zero);
    final (status, body) = route(options);
    return ResponseBody.fromString(
      jsonEncode(body),
      status,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}
