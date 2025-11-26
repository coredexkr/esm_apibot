import 'package:dio/dio.dart';
import 'package:esm_apibot/core/httpclient/dio_builder.dart';
import 'package:esm_apibot/core/utils/utils.dart';
import 'package:esm_apibot/rtm/bot/bot_abstract.dart';
import 'package:esm_apibot/rtm/models/rtm_inverter.dart';
import 'package:esm_apibot/rtm/models/rtm_result.dart';
import 'package:esm_apibot/rtm/models/smi.dart';


class CubeBot extends AbstractBot {
	
	@override Future<void> login(SiteMntInfo site, VendorClient client) async {
		final config = client.config;
		final dio    = client.dio;
		
		final payload = {
			'id': site.lgnId,
			'password': site.lgnPass,
			'smtype': 0,
		};

		await dio.postUri(
			config.loginUri,
			data: payload,
			options: Options(headers: config.headers),
		);
	}


	@override Future<RtmResult> fetch(SiteMntInfo site, VendorClient client) async {
		final config = client.config;
		final dio    = client.dio;

		final response = await dio.getUri(
			config.apiUri(site.code),
			options: Options(headers: config.headers),
		);

		final data = response.data;
		if (data is! List) {
			throw StateError('Cube fetch response must be a list');
		}

		final invs = <RtmInverter>[];

		for (var i = 0; i < data.length; i++) {
			final inv = data[i] as Map<String, dynamic>;
			invs.add(
				RtmInverter(
					no:		i + 1,
					run:	false,
					pwr:	AppUtils.toInt(inv['pac']),
					day:	AppUtils.toInt(inv['dailyyield']),
					yld:	AppUtils.toInt(inv['totalyield']),
				),
			);
		}
		return RtmResult(success: true, invs: invs);
	}
}