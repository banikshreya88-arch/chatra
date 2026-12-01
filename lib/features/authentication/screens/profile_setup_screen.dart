import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/chatra_colors.dart';
import '../../../models/user_model.dart';
import '../../../providers/app_providers.dart';

class ProfileSetupScreen extends ConsumerStatefulWidget {
  const ProfileSetupScreen({super.key});

  @override
  ConsumerState<ProfileSetupScreen> createState() => _ProfileSetupScreenState();
}

class _ProfileSetupScreenState extends ConsumerState<ProfileSetupScreen> {
  final _nameController = TextEditingController();
  final _bioController = TextEditingController(text: 'Hey there! I am using CHATRA.');
  bool _saving = false;

  Future<void> _saveProfile() async {
    final user = ref.read(authRepositoryProvider).currentUser;
    if (user == null || _nameController.text.trim().isEmpty) return;
    setState(() => _saving = true);

    final profile = UserModel(
      uid: user.uid,
      phone: user.phoneNumber ?? '',
      username: _nameController.text.trim(),
      bio: _bioController.text.trim(),
      isOnline: true,
      lastSeen: DateTime.now(),
    );

    await ref.read(authRepositoryProvider).saveUserProfile(profile);
    if (mounted) context.go('/chats');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create Profile')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(labelText: 'Username / Display Name'),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _bioController,
              decoration: const InputDecoration(labelText: 'Bio'),
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: _saving ? null : _saveProfile,
              style: FilledButton.styleFrom(backgroundColor: ChatraColors.neonPurple),
              child: const Text('Complete Setup'),
            ),
          ],
        ),
      ),
    );
  }
}
