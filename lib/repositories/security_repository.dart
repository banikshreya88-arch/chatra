import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:uuid/uuid.dart';

class SecurityRepository {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final _uuid = const Uuid();

  Future<void> blockUser(String currentUid, String targetUid) async {
    await _db
        .collection('users')
        .doc(currentUid)
        .collection('blockedUsers')
        .doc(targetUid)
        .set({'blockedAt': Timestamp.now()});
  }

  Future<void> unblockUser(String currentUid, String targetUid) async {
    await _db
        .collection('users')
        .doc(currentUid)
        .collection('blockedUsers')
        .doc(targetUid)
        .delete();
  }

  Future<void> reportUser({
    required String reporterUid,
    required String reportedUid,
    required String reason,
  }) async {
    await _db.collection('reports').doc(_uuid.v4()).set({
      'reporterUid': reporterUid,
      'reportedUid': reportedUid,
      'reason': reason,
      'createdAt': Timestamp.now(),
    });
  }
}
