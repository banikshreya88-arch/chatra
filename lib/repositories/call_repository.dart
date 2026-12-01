import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:uuid/uuid.dart';
import '../models/call_model.dart';

class CallRepository {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final _uuid = const Uuid();

  Stream<List<CallModel>> watchCallHistory(String uid) {
    return _db
        .collection('calls')
        .where('participantIds', arrayContains: uid)
        .orderBy('createdAt', descending: true)
        .limit(50)
        .snapshots()
        .map((snap) => snap.docs.map((d) => CallModel.fromMap(d.data())).toList());
  }

  Future<CallModel> createCall({
    required String callerId,
    required String callerName,
    required List<String> receiverIds,
    required String type,
  }) async {
    final call = CallModel(
      callId: _uuid.v4(),
      callerId: callerId,
      callerName: callerName,
      receiverIds: receiverIds,
      participantIds: {callerId, ...receiverIds}.toList(),
      type: type,
      isGroup: receiverIds.length > 1,
      status: 'ringing',
      createdAt: DateTime.now(),
    );
    await _db.collection('calls').doc(call.callId).set(call.toMap());
    return call;
  }

  Future<void> endCall(String callId) async {
    await _db.collection('calls').doc(callId).update({'status': 'ended'});
  }
}
