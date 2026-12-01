import 'package:cloud_firestore/cloud_firestore.dart';

class ChatModel {
  final String chatId;
  final String type; // 'private' or 'group'
  final String? groupName;
  final String? groupAvatar;
  final List<String> participantIds;
  final String lastMessageText;
  final String lastMessageSenderId;
  final DateTime updatedAt;
  final Map<String, int> unreadCounts;
  final List<String> pinnedBy;
  final List<String> mutedBy;
  final List<String> archivedBy;
  final int disappearingHours; // 0 = off
  final Map<String, bool> typingStatus;

  const ChatModel({
    required this.chatId,
    required this.type,
    this.groupName,
    this.groupAvatar,
    required this.participantIds,
    this.lastMessageText = '',
    this.lastMessageSenderId = '',
    required this.updatedAt,
    this.unreadCounts = const {},
    this.pinnedBy = const [],
    this.mutedBy = const [],
    this.archivedBy = const [],
    this.disappearingHours = 0,
    this.typingStatus = const {},
  });

  factory ChatModel.fromMap(Map<String, dynamic> map) {
    return ChatModel(
      chatId: map['chatId'] ?? '',
      type: map['type'] ?? 'private',
      groupName: map['groupName'],
      groupAvatar: map['groupAvatar'],
      participantIds: List<String>.from(map['participantIds'] ?? []),
      lastMessageText: map['lastMessageText'] ?? '',
      lastMessageSenderId: map['lastMessageSenderId'] ?? '',
      updatedAt: (map['updatedAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      unreadCounts: Map<String, int>.from(map['unreadCounts'] ?? {}),
      pinnedBy: List<String>.from(map['pinnedBy'] ?? []),
      mutedBy: List<String>.from(map['mutedBy'] ?? []),
      archivedBy: List<String>.from(map['archivedBy'] ?? []),
      disappearingHours: map['disappearingHours'] ?? 0,
      typingStatus: Map<String, bool>.from(map['typingStatus'] ?? {}),
    );
  }

  Map<String, dynamic> toMap() => {
        'chatId': chatId,
        'type': type,
        'groupName': groupName,
        'groupAvatar': groupAvatar,
        'participantIds': participantIds,
        'lastMessageText': lastMessageText,
        'lastMessageSenderId': lastMessageSenderId,
        'updatedAt': Timestamp.fromDate(updatedAt),
        'unreadCounts': unreadCounts,
        'pinnedBy': pinnedBy,
        'mutedBy': mutedBy,
        'archivedBy': archivedBy,
        'disappearingHours': disappearingHours,
        'typingStatus': typingStatus,
      };
}
