import 'package:esm_apibot/core/dartz/either.dart';
import 'package:esm_apibot/core/dartz/failure.dart';
import 'package:esm_apibot/core/httpclient/dio_builder.dart';
import 'package:esm_apibot/data/site_info_ds.dart';
import 'package:esm_apibot/rtm/bot/bot_factory.dart';
import 'package:esm_apibot/rtm/bot/vendor_config.dart';
import 'package:esm_apibot/rtm/models/rtm_result.dart';
import 'package:esm_apibot/rtm/reqst_dto/req_dto.dart';




class MspUseCase {
	final AgentSiteRepository repo;
	final RtmBotFactory				factory;
	final DioBuilder		builder;

	MspUseCase({
		required this.builder, 
		required this.repo,
		required this.factory,
	});


	Future<Either<Failure, List<RtmResult>>> call(RtmRequestDto dto) async {

		const vendors = {'cube', 'lasi', 'octo', 'hd', 'eco', 'novel', 'dass'};

		// 1. DOMAIN RULE
		if (dto.task != 'vendor')					return Left(Failure('지원하지 않는 작업 입니다: ${dto.task}'));
		if (!vendors.contains(dto.value))	return Left(Failure('지원하지 않는 벤더 입니다: ${dto.value}'));
	
		// 2. FETCH SMI LIST
		final eithers = await repo.findSites(agentId:dto.agentId, mps:dto.value);
		if (eithers.isLeft)		return Left(eithers.left);
	
		final smis = eithers.right;
		if (smis.isEmpty) 		return Left(Failure('{dto.value}에 등록된 발전소정보가 없습니다.'));

		// 3. BOT
		final config = VendorConfig.fromVendor(dto.value);
		final client = builder.build(config);
		final bot		 = factory.create(dto.value);
		final result = await bot.execute(smis, client);

		return Right(result);
	}
}
