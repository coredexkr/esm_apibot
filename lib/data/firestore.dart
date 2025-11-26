import 'package:dart_firebase_admin/dart_firebase_admin.dart';
import 'package:dart_firebase_admin/firestore.dart';

/// 앱 전체에서 공유해서 쓰는 Admin + Firestore 인스턴스
class FirestoreAdmin {
  static FirebaseAdminApp? _admin;
  static Firestore? _firestore;

  static Firestore get instance {
    if (_firestore != null) return _firestore!;

    // Cloud Run / GCP 환경에서는 Application Default Credentials 사용 권장
    // GOOGLE_APPLICATION_CREDENTIALS 환경변수 or 런타임 SA 자동 사용
    final admin = FirebaseAdminApp.initializeApp(
      'esm-apibot',
      Credential.fromApplicationDefaultCredentials(),
    );

    _admin = admin;
    _firestore = Firestore(admin);
    return _firestore!;
  }

  /// (선택) 프로세스 종료 시 호출할 수 있는 정리용
  static Future<void> close() async {
    await _admin?.close();
  }
}


