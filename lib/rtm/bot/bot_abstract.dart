import 'package:esm_apibot/core/httpclient/dio_builder.dart';
import 'package:esm_apibot/core/logger.dart';
import 'package:esm_apibot/core/utils/utils.dart';
import 'package:esm_apibot/rtm/models/rtm_result.dart';
import 'package:esm_apibot/rtm/models/smi.dart';


abstract class AbstractBot {
	Future<void>			login(SiteMntInfo site, VendorClient client);
	Future<RtmResult>	fetch(SiteMntInfo site, VendorClient client);

	Future<List<RtmResult>> execute(List<SiteMntInfo> sites, VendorClient client) async {
		await login(sites.first, client);
		await AppUtils.delay();

		final results = <RtmResult>[];
		for (final site in sites) {
			try {
				final reading = await fetch(site, client);
				results.add(reading);
			} catch (e, st) {
				AppLogger.instance.error('FAIL [${site.vendor}][${site.alias}]', err: e, st: st);
				results.add(RtmResult.failure());
			}
		}
		return results;
	}
}
