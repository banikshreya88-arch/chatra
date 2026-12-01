import 'package:cloud_firestore/cloud_firestore.dart';

class UserModel {
  final String uid;
  final String phone;
  final String username;
  final String bio;
  final String avatarUrl;
  final bool isOnline;
  final DateTime lastSeen;
  final List<String> fcmTokens;
  final bool twoFactorEnabled;
  final String? twoFactorPinHash;
  final Map<String, dynamic> privacySettings;

  const UserModel({
    required this.uid,
    required this.phone,
    required this.username,
    this.bio = 'Hey there! I am using CHATRA.',
    this.avatarUrl = '',
    this.isOnline = false,
    required this.lastSeen,
    this.fcmTokens = const [],
    this.twoFactorEnabled = false,
    this.twoFactorPinHash,
    this.privacySettings = const {
      'lastSeen': 'everyone',
      'profilePhoto': 'everyone',
      'status': 'contacts',
      'readReceipts': true,
    },
  });

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      uid: map['uid'] ?? '',
      phone: map['phone'] ?? '',
      username: map['username'] ?? '',
      bio: map['bio'] ?? '',
      avatarUrl: map['avatarUrl'] ?? '',
      isOnline: map['isOnline'] ?? false,
      lastSeen: (map['lastSeen'] as Timestamp?)?.toDate() ?? DateTime.now(),
      fcmTokens: List<String>.from(map['fcmTokens'] ?? []),
      twoFactorEnabled: map['twoFactorEnabled'] ?? false,
      twoFactorPinHash: map['twoFactorPinHash'],
      privacySettings: Map<String, dynamic>.from(map['privacySettings'] ?? {}),
    );
  }

  Map<String, dynamic> toMap() => {
        'uid': uid,
        'phone': phone,
        'username': username,
        'bio': bio,
        'avatarUrl': avatarUrl,
        'isOnline': isOnline,
        'lastSeen': Timestamp.fromDate(lastSeen),
        'fcmTokens': fcmTokens,
        'twoFactorEnabled': twoFactorEnabled,
        'twoFactorPinHash': twoFactorPinHash,
        'privacySettings': privacySettings,
      };
}
