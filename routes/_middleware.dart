import 'package:dart_frog/dart_frog.dart';
import 'package:esm_apibot/core/httpclient/dio_builder.dart';
import 'package:esm_apibot/core/exception/exception_middleware.dart';
import 'package:esm_apibot/data/firestore.dart';
import 'package:esm_apibot/data/site_info_ds.dart';

///전역핸들러
Handler middleware(Handler handler) {
	final firestore = FirestoreAdmin.instance;  // Firestore Admin 인스턴스 (프로세스 내 싱글톤)
	
  final repo = AgentSiteRepositoryImpl(firestore: firestore);
	final dioBuilder = DioBuilder();

	return handler
		.use(provider<AgentSiteRepository>((_) => repo))
		.use(provider<DioBuilder>((_) => dioBuilder))
		// .use(authMiddleware())
		// 마지막에 에러 핸들러를 감싸주면,
		// 아래 체인 전체에서 발생하는 예외를 다 잡을 수 있음
		.use(exceptionHandler());
}
