import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/chatra_colors.dart';
import '../../../providers/app_providers.dart';

class CreateStatusScreen extends ConsumerStatefulWidget {
  const CreateStatusScreen({super.key});

  @override
  ConsumerState<CreateStatusScreen> createState() => _CreateStatusScreenState();
}

class _CreateStatusScreenState extends ConsumerState<CreateStatusScreen> {
  final _textController = TextEditingController();

  Future<void> _publish() async {
    final text = _textController.text.trim();
    final user = ref.read(authRepositoryProvider).currentUser;
    if (text.isEmpty || user == null) return;

    await ref.read(statusRepositoryProvider).postStatus(
          userId: user.uid,
          username: user.phoneNumber ?? 'CHATRA User',
          type: 'text',
          content: text,
        );
    if (mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ChatraColors.neonPurple,
      appBar: AppBar(backgroundColor: Colors.transparent, title: const Text('New Status')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: TextField(
            controller: _textController,
            textAlign: TextAlign.center,
            maxLines: 5,
            style: const TextStyle(fontSize: 24, color: Colors.white, fontWeight: FontWeight.w700),
            decoration: const InputDecoration(
              hintText: 'Type a 24h status...',
              hintStyle: TextStyle(color: Colors.white60),
              border: InputBorder.none,
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _publish,
        child: const Icon(Icons.send_rounded),
      ),
    );
  }
}
