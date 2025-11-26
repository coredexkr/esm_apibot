import 'package:dart_frog/dart_frog.dart';

Response onRequest(RequestContext context) {
	return Response.json(body: {
		'service':	'esm_botapi',
		'status':		'ok',
		'message':	'Energen PMS bot running',
	});
}