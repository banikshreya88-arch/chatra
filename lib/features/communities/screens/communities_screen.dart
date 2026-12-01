import 'package:flutter/material.dart';
import '../../../core/theme/chatra_colors.dart';

class CommunitiesScreen extends StatelessWidget {
  const CommunitiesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Communities & Channels')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          ListTile(
            leading: CircleAvatar(
              backgroundColor: Color(0x228B5CF6),
              child: Icon(Icons.groups_rounded, color: ChatraColors.neonPurple),
            ),
            title: Text('Tech & Flutter Community'),
            subtitle: Text('Announcement group + 4 linked topic groups'),
          ),
          ListTile(
            leading: CircleAvatar(
              backgroundColor: Color(0x2206B6D4),
              child: Icon(Icons.campaign_rounded, color: ChatraColors.cyanGlow),
            ),
            title: Text('CHATRA Official Channel'),
            subtitle: Text('Product updates and announcements'),
          ),
        ],
      ),
    );
  }
}
