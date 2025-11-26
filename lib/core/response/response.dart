
// Exception -> exceptionHandler - > Apierror


import 'package:dart_frog/dart_frog.dart';

class ApiError {
	final String code;
	final String message;

	const ApiError({
		required this.code,
		required this.message,
	});

	Map<String, dynamic> toJson() => {'code': code, 'message': message};
}


/// 공통응답
class ApiResponse {
	final bool success;
	final dynamic data;
	final ApiError? error;

	const ApiResponse._({
		required this.success,
		this.data,
		this.error,
	});

	factory ApiResponse.success(dynamic data) {
		return ApiResponse._(
			success: true,
			data: data,
			error: null,
		);
	}

	factory ApiResponse.failure({
		required String code,
		required String message,
	}) {
		return ApiResponse._(
			success: false,
			data: null,
			error: ApiError(code: code, message: message),
		);
	}

	Map<String, dynamic> toJson() => {
				'success': success,
				if (data != null) 'data': data,
				if (error != null) 'error': error!.toJson(),
			};

	/// 🔥 Dart Frog Response로 바로 변환하는 helper
	Response toResponse({
		int statusCode = 200,
		Map<String, Object>? headers,
	}) {
		return Response.json(
			statusCode: statusCode,
			headers: headers ?? {},
			body: toJson(),
		);
	}
}
