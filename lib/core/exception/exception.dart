
class MethodNotAllowedException implements Exception {
	final String message;
	final String allow; // "POST", "GET, POST"
	MethodNotAllowedException(this.message, {required this.allow});

	@override String toString() => 'MethodNotAllowed: $message';
}


class ValidationException implements Exception {
	final String message;
	ValidationException(this.message);

	@override String toString() => 'ValidationException: $message';
}


class AuthException implements Exception {
	final int statusCode;	/// 401, 403 같은 HTTP 코드
	final String message;
	AuthException(this.message, {this.statusCode = 401});

	@override String toString() => 'AuthException($statusCode): $message';
}


class NotFoundException implements Exception {
  final String message;
  NotFoundException(this.message);

  @override String toString() => 'NotFoundException: $message';
}


class RateLimitException implements Exception {
  final String message;
  final int retryAfter; // seconds
  RateLimitException(this.message, {this.retryAfter = 1});

  @override String toString() => 'RateLimitException(retryAfter: $retryAfter): $message';
}