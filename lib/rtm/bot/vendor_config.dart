
class VendorConfig {
	final Uri baseUri;
	final Uri loginUri;
	final Uri Function(String code) apiUri;   // code 기반 동적 생성
	final Map<String, String> headers;

	const VendorConfig({
		required this.baseUri,
		required this.loginUri,
		required this.apiUri,
		required this.headers,
	});

	// Vendor 구분 enum/string을 사용하여 Factory처럼 불러오기
	static VendorConfig fromVendor(String vendor) {
		switch (vendor) {
			case 'cube':
				return VendorConfig(
					baseUri: Uri.parse('https://cube.example.com'),
					loginUri: Uri.parse('https://cube.example.com/login'),
					apiUri: (code) => Uri.parse('https://cube.example.com/api/$code'),
					headers: {
						'User-Agent': 'esm-rtm-bot/1.0',
					},
				);

			case 'lasi':
				return VendorConfig(
					baseUri: Uri.parse('https://lasi.example.com'),
					loginUri: Uri.parse('https://lasi.example.com/login'),
					apiUri: (code) => Uri.parse('https://lasi.example.com/api/$code'),
					headers: {
						'User-Agent': 'esm-rtm-bot/1.0',
					},
				);

			default:
				throw StateError('지원하지 않는 vendor: $vendor');
		}
	}
}
