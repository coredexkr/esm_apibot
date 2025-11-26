// lib/core/middleware/error_middleware.dart
import 'package:dart_frog/dart_frog.dart';
import 'package:esm_apibot/core/exception/exception.dart';
import 'package:esm_apibot/core/logger.dart';
import 'package:esm_apibot/core/response/response.dart';

// ignore: slash_for_doc_comments
/**
ValidationException → 400
AuthException → 401/403
MethodNotAllowedException → 405 + Allow 헤더
나머지 → 500
 */


// Exception → Response 변환
Middleware exceptionHandler() {
	final logger = AppLogger.instance;
	return (Handler handler) {
		return (RequestContext context) async {

			try {
				return await handler(context);


			// VALIDATIAON
			} on ValidationException catch (e, st) {
				logger.warn('Validation error: $e');
				logger.debug('Stack: $st');

				final body = ApiResponse.failure(code: 'validation_error', message: e.message).toJson();
				return Response.json(statusCode: 400, body: body);


			// AUTH
			} on AuthException catch (e, st) {
				logger.warn('Auth error: $e');
				logger.debug('Stack: $st');

				final body = ApiResponse.failure(code: 'auth_error', message: e.message).toJson();
				return Response.json(statusCode: e.statusCode, body: body);


			// HTTP METHOD
			} on MethodNotAllowedException catch (e, st) {
				logger.warn('Method not allowed: $e');
				logger.debug('Stack: $st');

				final body = ApiResponse.failure(code: 'method_not_allowed',message: e.message).toJson();
				return Response.json(statusCode: 405, headers: {'Allow': e.allow}, body: body);


			// NOT FOUND
			} on NotFoundException catch (e, st) {
				logger.warn('Not found: $e');
				logger.debug('Stack: $st');

				return ApiResponse.failure(code: 'not_found', message: e.message).toResponse(statusCode: 404);
				// final body = ApiResponse.failure(code: 'not_found', message: e.message).toJson();
				// return Response.json(statusCode: 404, body: body);


			// RATE-LIMITS
			} on RateLimitException catch (e, st) {
				logger.warn('Rate limit: $e');
				logger.debug('Stack: $st');

				return ApiResponse.failure(code: 'rate_limit', message: e.message).toResponse(statusCode: 429,headers: {'Retry-After': e.retryAfter.toString()});
				// final body = ApiResponse.failure(code: 'rate_limit', message: e.message).toJson();
				// return Response.json(statusCode: 429, headers: {'Retry-After': e.retryAfter.toString()}, body: body);


			// UNHANDLED
			} catch (e, st) {
				logger.error('Unhandled exception: $e', st:st);
				return ApiResponse.failure(code: 'rate_limit', message: '서버 내부 오류가 발생했습니다.').toResponse(statusCode: 500);

				// final body = ApiResponse.failure(code: 'internal_server_error', message: '서버 내부 오류가 발생했습니다.').toJson();
				// return Response.json(statusCode: 500, body: body);
				// return ApiResponse.failure(code: 'internal_server_error', message: '서버 내부 오류가 발생했습니다.');
			}
		};
	};
}
