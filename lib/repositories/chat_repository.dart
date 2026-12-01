import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:uuid/uuid.dart';
import '../models/chat_model.dart';
import '../models/message_model.dart';

abstract class ChatRepository {
  Stream<List<ChatModel>> watchUserChats(String uid);
  Stream<List<MessageModel>> watchMessages(String chatId);
  Future<String> getOrCreatePrivateChat(String currentUid, String peerUid);
  Future<void> sendMessage(String chatId, MessageModel message);
  Future<void> editMessage(String chatId, String messageId, String newText);
  Future<void> deleteMessageForEveryone(String chatId, String messageId);
  Future<void> setTyping(String chatId, String uid, bool isTyping);
  Future<void> markAsRead(String chatId, String uid);
  Future<void> togglePin(String chatId, String uid, bool pin);
  Future<void> toggleMute(String chatId, String uid, bool mute);
  Future<void> toggleArchive(String chatId, String uid, bool archive);
}

class FirebaseChatRepository implements ChatRepository {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final _uuid = const Uuid();

  @override
  Stream<List<ChatModel>> watchUserChats(String uid) {
    return _db
        .collection('chats')
        .where('participantIds', arrayContains: uid)
        .orderBy('updatedAt', descending: true)
        .snapshots()
        .map((snap) => snap.docs.map((d) => ChatModel.fromMap(d.data())).toList());
  }

  @override
  Stream<List<MessageModel>> watchMessages(String chatId) {
    return _db
        .collection('chats')
        .doc(chatId)
        .collection('messages')
        .orderBy('createdAt', descending: true)
        .limit(100)
        .snapshots()
        .map((snap) => snap.docs.map((d) => MessageModel.fromMap(d.data())).toList());
  }

  @override
  Future<String> getOrCreatePrivateChat(String currentUid, String peerUid) async {
    final ids = [currentUid, peerUid]..sort();
    final chatId = '${ids[0]}_${ids[1]}';
    final doc = await _db.collection('chats').doc(chatId).get();
    if (!doc.exists) {
      final chat = ChatModel(
        chatId: chatId,
        type: 'private',
        participantIds: ids,
        updatedAt: DateTime.now(),
      );
      await _db.collection('chats').doc(chatId).set(chat.toMap());
    }
    return chatId;
  }

  @override
  Future<void> sendMessage(String chatId, MessageModel message) async {
    final id = message.messageId.isEmpty ? _uuid.v4() : message.messageId;
    final msgMap = message.toMap()..['messageId'] = id;

    final batch = _db.batch();
    final msgRef = _db.collection('chats').doc(chatId).collection('messages').doc(id);
    final chatRef = _db.collection('chats').doc(chatId);

    batch.set(msgRef, msgMap);
    batch.update(chatRef, {
      'lastMessageText': message.type == 'text' ? message.content : '[${message.type.toUpperCase()}]',
      'lastMessageSenderId': message.senderId,
      'updatedAt': Timestamp.fromDate(message.createdAt),
    });
    await batch.commit();
  }

  @override
  Future<void> editMessage(String chatId, String messageId, String newText) async {
    await _db
        .collection('chats')
        .doc(chatId)
        .collection('messages')
        .doc(messageId)
        .update({'content': newText, 'isEdited': true});
  }

  @override
  Future<void> deleteMessageForEveryone(String chatId, String messageId) async {
    await _db
        .collection('chats')
        .doc(chatId)
        .collection('messages')
        .doc(messageId)
        .update({'isDeletedForEveryone': true, 'content': 'This message was deleted'});
  }

  @override
  Future<void> setTyping(String chatId, String uid, bool isTyping) async {
    await _db.collection('chats').doc(chatId).update({'typingStatus.$uid': isTyping});
  }

  @override
  Future<void> markAsRead(String chatId, String uid) async {
    await _db.collection('chats').doc(chatId).update({'unreadCounts.$uid': 0});
  }

  @override
  Future<void> togglePin(String chatId, String uid, bool pin) async {
    await _db.collection('chats').doc(chatId).update({
      'pinnedBy': pin ? FieldValue.arrayUnion([uid]) : FieldValue.arrayRemove([uid]),
    });
  }

  @override
  Future<void> toggleMute(String chatId, String uid, bool mute) async {
    await _db.collection('chats').doc(chatId).update({
      'mutedBy': mute ? FieldValue.arrayUnion([uid]) : FieldValue.arrayRemove([uid]),
    });
  }

  @override
  Future<void> toggleArchive(String chatId, String uid, bool archive) async {
    await _db.collection('chats').doc(chatId).update({
      'archivedBy': archive ? FieldValue.arrayUnion([uid]) : FieldValue.arrayRemove([uid]),
    });
  }
}
