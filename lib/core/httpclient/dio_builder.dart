import 'package:dio/dio.dart';
import 'package:esm_apibot/rtm/bot/vendor_config.dart';

class VendorClient {
	final Dio dio;
	final VendorConfig config;

	VendorClient({
		required this.dio,
		required this.config,
	});
}


class DioBuilder {
	final Duration timeout;
	DioBuilder({this.timeout = const Duration(seconds: 10)});

	VendorClient build(VendorConfig config) {
		final dio = Dio(
			BaseOptions(
				baseUrl: config.baseUri.toString(),
				headers: config.headers,
				connectTimeout: timeout,
				receiveTimeout: timeout,
			),
		);

		return VendorClient(dio: dio, config: config);
	}
}