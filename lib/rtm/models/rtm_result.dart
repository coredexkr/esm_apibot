import 'package:esm_apibot/rtm/models/rtm_inverter.dart';
import 'package:esm_apibot/rtm/models/smi.dart';

/// 단일 사이트에 대한 크롤링 결과
class RtmResult {
	final bool success;
	final List<RtmInverter> invs;

	RtmResult({
		required this.success,
		required this.invs,
	});

	factory RtmResult.failure() => RtmResult(success: false, invs: const []);

	/// API 응답용 DTO (site 정보와 합쳐서)
	Map<String, dynamic> toDto(SiteMntInfo site) {
		return {
			'siteId':		site.id,
			'alias':		site.alias,
			'vendor':		site.vendor,
			'success':	success,
			'invs':			invs.map((e) => e.toJson()).toList(),
		};
	}
}
