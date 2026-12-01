import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:uuid/uuid.dart';
import '../models/status_model.dart';

class StatusRepository {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final _uuid = const Uuid();

  Stream<List<StatusModel>> watchActiveStatuses() {
    return _db
        .collection('statuses')
        .where('expiresAt', isGreaterThan: Timestamp.now())
        .orderBy('expiresAt', descending: false)
        .snapshots()
        .map((snap) => snap.docs.map((d) => StatusModel.fromMap(d.data())).toList());
  }

  Future<void> postStatus({
    required String userId,
    required String username,
    required String type,
    required String content,
    String? caption,
    int bgColorValue = 0xFF8B5CF6,
  }) async {
    final now = DateTime.now();
    final status = StatusModel(
      statusId: _uuid.v4(),
      userId: userId,
      username: username,
      type: type,
      content: content,
      caption: caption,
      bgColorValue: bgColorValue,
      createdAt: now,
      expiresAt: now.add(const Duration(hours: 24)),
    );
    await _db.collection('statuses').doc(status.statusId).set(status.toMap());
  }

  Future<void> markViewed(String statusId, String viewerUid) async {
    await _db.collection('statuses').doc(statusId).update({
      'viewers': FieldValue.arrayUnion([viewerUid]),
    });
  }

  Future<void> reactToStatus(String statusId, String uid, String emoji) async {
    await _db.collection('statuses').doc(statusId).update({
      'reactions.$uid': emoji,
    });
  }
}
