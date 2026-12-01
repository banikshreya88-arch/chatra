import 'package:cloud_firestore/cloud_firestore.dart';

class GroupModel {
  final String groupId;
  final String name;
  final String description;
  final String avatarUrl;
  final List<String> memberIds;
  final List<String> adminIds;
  final bool onlyAdminsCanSend;
  final String inviteCode;
  final String createdBy;
  final DateTime createdAt;

  const GroupModel({
    required this.groupId,
    required this.name,
    this.description = '',
    this.avatarUrl = '',
    required this.memberIds,
    required this.adminIds,
    this.onlyAdminsCanSend = false,
    required this.inviteCode,
    required this.createdBy,
    required this.createdAt,
  });

  factory GroupModel.fromMap(Map<String, dynamic> map) {
    return GroupModel(
      groupId: map['groupId'] ?? '',
      name: map['name'] ?? '',
      description: map['description'] ?? '',
      avatarUrl: map['avatarUrl'] ?? '',
      memberIds: List<String>.from(map['memberIds'] ?? []),
      adminIds: List<String>.from(map['adminIds'] ?? []),
      onlyAdminsCanSend: map['onlyAdminsCanSend'] ?? false,
      inviteCode: map['inviteCode'] ?? '',
      createdBy: map['createdBy'] ?? '',
      createdAt: (map['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() => {
        'groupId': groupId,
        'name': name,
        'description': description,
        'avatarUrl': avatarUrl,
        'memberIds': memberIds,
        'adminIds': adminIds,
        'onlyAdminsCanSend': onlyAdminsCanSend,
        'inviteCode': inviteCode,
        'createdBy': createdBy,
        'createdAt': Timestamp.fromDate(createdAt),
      };
}
