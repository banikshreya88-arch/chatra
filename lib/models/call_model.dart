import 'package:cloud_firestore/cloud_firestore.dart';

class CallModel {
  final String callId;
  final String callerId;
  final String callerName;
  final List<String> receiverIds;
  final List<String> participantIds;
  final String type; // audio, video
  final bool isGroup;
  final String status; // ringing, active, ended, missed
  final DateTime createdAt;

  const CallModel({
    required this.callId,
    required this.callerId,
    required this.callerName,
    required this.receiverIds,
    required this.participantIds,
    required this.type,
    this.isGroup = false,
    this.status = 'ringing',
    required this.createdAt,
  });

  factory CallModel.fromMap(Map<String, dynamic> map) {
    return CallModel(
      callId: map['callId'] ?? '',
      callerId: map['callerId'] ?? '',
      callerName: map['callerName'] ?? '',
      receiverIds: List<String>.from(map['receiverIds'] ?? []),
      participantIds: List<String>.from(map['participantIds'] ?? []),
      type: map['type'] ?? 'audio',
      isGroup: map['isGroup'] ?? false,
      status: map['status'] ?? 'ringing',
      createdAt: (map['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() => {
        'callId': callId,
        'callerId': callerId,
        'callerName': callerName,
        'receiverIds': receiverIds,
        'participantIds': participantIds,
        'type': type,
        'isGroup': isGroup,
        'status': status,
        'createdAt': Timestamp.fromDate(createdAt),
      };
}
