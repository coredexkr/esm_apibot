import 'package:dart_frog/dart_frog.dart';
import 'package:esm_apibot/core/exception/exception.dart';
import 'package:esm_apibot/core/httpclient/dio_builder.dart';
import 'package:esm_apibot/core/response/response.dart';
import 'package:esm_apibot/data/site_info_ds.dart';
import 'package:esm_apibot/rtm/bot/bot_factory.dart';
import 'package:esm_apibot/rtm/reqst_dto/req_dto.dart';
import 'package:esm_apibot/rtm/usecase/msp_uc.dart';


//* HTTP ADAPTER
Future<Response> onRequest(RequestContext context) async {

	// 1.METHODE 검증
	if (context.request.method != HttpMethod.post) {
		throw MethodNotAllowedException('허용되지 않은 메서드입니다', allow: 'POST');
	}

	// 2. AUTH

	// 3. DTO ADAPTER
	final body = await context.request.json() as Map<String, dynamic>;
	final dto = RtmRequestDto.fromJson(body);
	if (!dto.isValid) {
		throw ValidationException(dto.error ?? 'invalid_input');
	}


  // 3. UseCase 생성
	final repo 		= context.read<AgentSiteRepository>();
	final client	= context.read<DioBuilder>();
	final factory	= context.read<RtmBotFactory>();
	final usecase = MspUseCase(repo:repo, factory:factory, builder:client);

	// 4. UseCase 호출
	final result = await usecase.call(dto);

	// 5. RESULT HTTP WRAPPING
	return result.fold(
		(fail) => ApiResponse.failure(code: 'service_error', message: fail.message).toResponse(statusCode: 500),
		(data) => ApiResponse.success(data).toResponse(statusCode: 200),
	);
	
}