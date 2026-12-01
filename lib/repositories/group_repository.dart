import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:uuid/uuid.dart';
import '../models/chat_model.dart';
import '../models/group_model.dart';

class GroupRepository {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final _uuid = const Uuid();

  Future<String> createGroup({
    required String name,
    required String creatorUid,
    required List<String> memberIds,
    String description = '',
  }) async {
    final groupId = _uuid.v4();
    final allMembers = {...memberIds, creatorUid}.toList();
    final inviteCode = _uuid.v4().substring(0, 8).toUpperCase();

    final group = GroupModel(
      groupId: groupId,
      name: name,
      description: description,
      memberIds: allMembers,
      adminIds: [creatorUid],
      inviteCode: inviteCode,
      createdBy: creatorUid,
      createdAt: DateTime.now(),
    );

    final chat = ChatModel(
      chatId: groupId,
      type: 'group',
      groupName: name,
      participantIds: allMembers,
      lastMessageText: 'Group created',
      lastMessageSenderId: creatorUid,
      updatedAt: DateTime.now(),
    );

    final batch = _db.batch();
    batch.set(_db.collection('groups').doc(groupId), group.toMap());
    batch.set(_db.collection('chats').doc(groupId), chat.toMap());
    await batch.commit();
    return groupId;
  }

  Future<void> addMember(String groupId, String uid) async {
    await _db.collection('groups').doc(groupId).update({
      'memberIds': FieldValue.arrayUnion([uid]),
    });
    await _db.collection('chats').doc(groupId).update({
      'participantIds': FieldValue.arrayUnion([uid]),
    });
  }

  Future<void> removeMember(String groupId, String uid) async {
    await _db.collection('groups').doc(groupId).update({
      'memberIds': FieldValue.arrayRemove([uid]),
      'adminIds': FieldValue.arrayRemove([uid]),
    });
    await _db.collection('chats').doc(groupId).update({
      'participantIds': FieldValue.arrayRemove([uid]),
    });
  }

  Future<void> promoteAdmin(String groupId, String uid) async {
    await _db.collection('groups').doc(groupId).update({
      'adminIds': FieldValue.arrayUnion([uid]),
    });
  }
}
