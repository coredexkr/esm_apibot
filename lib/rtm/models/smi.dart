
class SiteMntInfo {
	final String	id;
	final String	agent;
	final String	vendor;
	final String	code;
	final String	alias;
	final String	zone;
	final String	lgnId;
	final String	lgnPass;
	final String	memo;

	SiteMntInfo({
		required this.id,
		required this.agent,
		required this.vendor,
		required this.code,
		required this.alias,
		required this.zone,
		required this.lgnId,
		required this.lgnPass,
		required this.memo,
	});

	// Firestore -> Model 변환용 팩토리 (필요 시)
	factory SiteMntInfo.fromMap(String id, Map<String, dynamic> map) {
		return SiteMntInfo(
			id: id,
			agent:		map['agentId']	as String,
			vendor:		map['vendor']		as String,
			code:			map['code']			as String,
			alias:		map['alias']		as String,
			zone:			map['zone']			as String,
			lgnId:		map['lgnId']		as String,
			lgnPass:	map['lgnPass']	as String,
			memo:			map['memo']			as String,
		);
	}
}