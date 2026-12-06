/// One error type for every failed API call. Mirrors the backend error envelope:
/// `{ "error": { statusCode, code, message, details?, path, requestId, timestamp } }`.
class ApiException implements Exception {
  const ApiException({
    required this.code,
    required this.message,
    this.statusCode,
    this.details = const [],
    this.requestId,
  });

  /// HTTP status; null for network/timeout errors.
  final int? statusCode;

  /// Machine-readable code from the backend (e.g. `VALIDATION_ERROR`) or a
  /// client-side code: `NETWORK_ERROR`, `TIMEOUT`, `CANCELLED`, `INVALID_RESPONSE`.
  final String code;
  final String message;
  final List<FieldError> details;
  final String? requestId;

  static const network = 'NETWORK_ERROR';
  static const timeout = 'TIMEOUT';
  static const cancelled = 'CANCELLED';
  static const invalidResponse = 'INVALID_RESPONSE';

  bool get isNetwork => code == network || code == timeout;
  bool get isUnauthorized => statusCode == 401;

  /// Parses the backend error envelope; falls back to a generic error.
  factory ApiException.fromResponse(int? statusCode, Object? body) {
    if (body is Map<String, dynamic> && body['error'] is Map<String, dynamic>) {
      final e = body['error'] as Map<String, dynamic>;
      return ApiException(
        statusCode: statusCode,
        code: e['code'] as String? ?? 'ERROR',
        message: e['message'] as String? ?? 'Unexpected error',
        requestId: e['requestId'] as String?,
        details: (e['details'] as List? ?? const [])
            .whereType<Map<String, dynamic>>()
            .map(FieldError.fromJson)
            .toList(),
      );
    }
    return ApiException(
      statusCode: statusCode,
      code: invalidResponse,
      message: 'Unexpected response from server',
    );
  }

  @override
  String toString() => 'ApiException($statusCode, $code, $message)';
}

class FieldError {
  const FieldError({required this.field, required this.messages});

  final String field;
  final List<String> messages;

  factory FieldError.fromJson(Map<String, dynamic> json) => FieldError(
    field: json['field'] as String? ?? '',
    messages: (json['messages'] as List? ?? const []).cast<String>(),
  );
}
