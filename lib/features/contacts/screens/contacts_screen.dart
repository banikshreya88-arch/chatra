import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/chatra_colors.dart';
import '../../../models/user_model.dart';
import '../../../providers/app_providers.dart';

class ContactsScreen extends ConsumerWidget {
  const ContactsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentUid = ref.watch(authRepositoryProvider).currentUser?.uid ?? '';

    return Scaffold(
      appBar: AppBar(title: const Text('Select Contact')),
      body: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
        stream: FirebaseFirestore.instance.collection('users').snapshots(),
        builder: (context, snap) {
          final docs = snap.data?.docs ?? [];
          final users = docs
              .map((d) => UserModel.fromMap(d.data()))
              .where((u) => u.uid != currentUid)
              .toList();

          if (users.isEmpty) {
            return const Center(child: Text('No other registered CHATRA users found yet.'));
          }

          return ListView.builder(
            itemCount: users.length,
            itemBuilder: (context, i) {
              final u = users[i];
              return ListTile(
                leading: const CircleAvatar(
                  backgroundColor: ChatraColors.neonPurple,
                  child: Icon(Icons.person_rounded, color: Colors.white),
                ),
                title: Text(u.username),
                subtitle: Text(u.bio),
                onTap: () async {
                  final chatId = await ref
                      .read(chatRepositoryProvider)
                      .getOrCreatePrivateChat(currentUid, u.uid);
                  if (context.mounted) {
                    context.pushReplacement('/chat/$chatId', extra: u.username);
                  }
                },
              );
            },
          );
        },
      ),
    );
  }
}
