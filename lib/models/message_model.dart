import 'package:cloud_firestore/cloud_firestore.dart';

class MessageModel {
  final String messageId;
  final String senderId;
  final String type; // text, image, video, audio, document, poll, location, sticker, gif
  final String content;
  final String? mediaUrl;
  final String? replyToMessageId;
  final String? replyToPreview;
  final String status; // sent, delivered, read
  final bool isEdited;
  final bool isDeletedForEveryone;
  final List<String> deletedFor;
  final Map<String, dynamic>? pollData;
  final Map<String, double>? locationData;
  final DateTime createdAt;

  const MessageModel({
    required this.messageId,
    required this.senderId,
    required this.type,
    required this.content,
    this.mediaUrl,
    this.replyToMessageId,
    this.replyToPreview,
    this.status = 'sent',
    this.isEdited = false,
    this.isDeletedForEveryone = false,
    this.deletedFor = const [],
    this.pollData,
    this.locationData,
    required this.createdAt,
  });

  factory MessageModel.fromMap(Map<String, dynamic> map) {
    return MessageModel(
      messageId: map['messageId'] ?? '',
      senderId: map['senderId'] ?? '',
      type: map['type'] ?? 'text',
      content: map['content'] ?? '',
      mediaUrl: map['mediaUrl'],
      replyToMessageId: map['replyToMessageId'],
      replyToPreview: map['replyToPreview'],
      status: map['status'] ?? 'sent',
      isEdited: map['isEdited'] ?? false,
      isDeletedForEveryone: map['isDeletedForEveryone'] ?? false,
      deletedFor: List<String>.from(map['deletedFor'] ?? []),
      pollData: map['pollData'] != null ? Map<String, dynamic>.from(map['pollData']) : null,
      locationData: map['locationData'] != null
          ? Map<String, double>.from(map['locationData'])
          : null,
      createdAt: (map['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() => {
        'messageId': messageId,
        'senderId': senderId,
        'type': type,
        'content': content,
        'mediaUrl': mediaUrl,
        'replyToMessageId': replyToMessageId,
        'replyToPreview': replyToPreview,
        'status': status,
        'isEdited': isEdited,
        'isDeletedForEveryone': isDeletedForEveryone,
        'deletedFor': deletedFor,
        'pollData': pollData,
        'locationData': locationData,
        'createdAt': Timestamp.fromDate(createdAt),
      };
}
