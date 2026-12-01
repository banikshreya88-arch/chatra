import 'package:cloud_firestore/cloud_firestore.dart';

class StatusModel {
  final String statusId;
  final String userId;
  final String username;
  final String type; // text, image, video
  final String content; // text or mediaUrl
  final String? caption;
  final int bgColorValue;
  final List<String> viewers;
  final Map<String, String> reactions;
  final DateTime createdAt;
  final DateTime expiresAt;

  const StatusModel({
    required this.statusId,
    required this.userId,
    required this.username,
    required this.type,
    required this.content,
    this.caption,
    this.bgColorValue = 0xFF8B5CF6,
    this.viewers = const [],
    this.reactions = const {},
    required this.createdAt,
    required this.expiresAt,
  });

  factory StatusModel.fromMap(Map<String, dynamic> map) {
    return StatusModel(
      statusId: map['statusId'] ?? '',
      userId: map['userId'] ?? '',
      username: map['username'] ?? '',
      type: map['type'] ?? 'text',
      content: map['content'] ?? '',
      caption: map['caption'],
      bgColorValue: map['bgColorValue'] ?? 0xFF8B5CF6,
      viewers: List<String>.from(map['viewers'] ?? []),
      reactions: Map<String, String>.from(map['reactions'] ?? {}),
      createdAt: (map['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      expiresAt: (map['expiresAt'] as Timestamp?)?.toDate() ??
          DateTime.now().add(const Duration(hours: 24)),
    );
  }

  Map<String, dynamic> toMap() => {
        'statusId': statusId,
        'userId': userId,
        'username': username,
        'type': type,
        'content': content,
        'caption': caption,
        'bgColorValue': bgColorValue,
        'viewers': viewers,
        'reactions': reactions,
        'createdAt': Timestamp.fromDate(createdAt),
        'expiresAt': Timestamp.fromDate(expiresAt),
      };
}
