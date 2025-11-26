import 'package:dart_firebase_admin/firestore.dart';
import 'package:esm_apibot/core/dartz/either.dart';
import 'package:esm_apibot/core/dartz/failure.dart';
import 'package:esm_apibot/core/logger.dart';
import 'package:esm_apibot/rtm/models/smi.dart';

abstract class AgentSiteRepository {
	Future<Either<Failure, List<SiteMntInfo>>> findSites({
		required String agentId,
		required String mps,
	});
}

class AgentSiteRepositoryImpl implements AgentSiteRepository {
	final Firestore firestore;
	final logger = AppLogger.instance;
	AgentSiteRepositoryImpl({
		required this.firestore,
	});

	@override
	Future<Either<Failure, List<SiteMntInfo>>> findSites({
		required String agentId,
		required String mps,
	}) async {
		try {
			// 예시: /agents/{agentId}/sites where mps == {mps}
			final sitesCollection = firestore
					.collection('agents')
					.doc(agentId)
					.collection('sites');

			final query =
					sitesCollection.where('mps', WhereFilter.equal, mps);

			final snapshot = await query.get(); // QuerySnapshot

			final sites = snapshot.docs.map((doc) => SiteMntInfo.fromMap(doc.id,doc.data())).toList();

			if (sites.isEmpty) {
				return Left(Failure('해당 agentId / mps 에 대한 사이트가 없습니다.'));
			}
			return Right(sites);

		} catch (e, st) {
			logger.error('[AgentSiteRepositoryImpl] Firestore 조회 실패', err:e, st:st);
			return Left(Failure('DB 조회 중 오류가 발생했습니다.'));
		}
	}
}