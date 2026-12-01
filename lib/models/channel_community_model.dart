class ChannelModel {
  final String channelId;
  final String name;
  final String description;
  final String ownerId;
  final int subscriberCount;
  final bool isVerified;

  const ChannelModel({
    required this.channelId,
    required this.name,
    required this.description,
    required this.ownerId,
    this.subscriberCount = 0,
    this.isVerified = false,
  });

  factory ChannelModel.fromMap(Map<String, dynamic> map) => ChannelModel(
        channelId: map['channelId'] ?? '',
        name: map['name'] ?? '',
        description: map['description'] ?? '',
        ownerId: map['ownerId'] ?? '',
        subscriberCount: map['subscriberCount'] ?? 0,
        isVerified: map['isVerified'] ?? false,
      );

  Map<String, dynamic> toMap() => {
        'channelId': channelId,
        'name': name,
        'description': description,
        'ownerId': ownerId,
        'subscriberCount': subscriberCount,
        'isVerified': isVerified,
      };
}

class CommunityModel {
  final String communityId;
  final String name;
  final String description;
  final String creatorId;
  final List<String> linkedGroupIds;

  const CommunityModel({
    required this.communityId,
    required this.name,
    required this.description,
    required this.creatorId,
    this.linkedGroupIds = const [],
  });

  factory CommunityModel.fromMap(Map<String, dynamic> map) => CommunityModel(
        communityId: map['communityId'] ?? '',
        name: map['name'] ?? '',
        description: map['description'] ?? '',
        creatorId: map['creatorId'] ?? '',
        linkedGroupIds: List<String>.from(map['linkedGroupIds'] ?? []),
      );

  Map<String, dynamic> toMap() => {
        'communityId': communityId,
        'name': name,
        'description': description,
        'creatorId': creatorId,
        'linkedGroupIds': linkedGroupIds,
      };
}
