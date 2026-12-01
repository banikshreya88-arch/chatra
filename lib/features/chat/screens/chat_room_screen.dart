import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import '../../../core/theme/chatra_colors.dart';
import '../../../models/message_model.dart';
import '../../../providers/app_providers.dart';

class ChatRoomScreen extends ConsumerStatefulWidget {
  final String chatId;
  final String title;

  const ChatRoomScreen({super.key, required this.chatId, required this.title});

  @override
  ConsumerState<ChatRoomScreen> createState() => _ChatRoomScreenState();
}

class _ChatRoomScreenState extends ConsumerState<ChatRoomScreen> {
  final _msgController = TextEditingController();
  MessageModel? _replyTo;

  Future<void> _sendText() async {
    final text = _msgController.text.trim();
    final uid = ref.read(authRepositoryProvider).currentUser?.uid;
    if (text.isEmpty || uid == null) return;

    _msgController.clear();
    final msg = MessageModel(
      messageId: '',
      senderId: uid,
      type: 'text',
      content: text,
      replyToMessageId: _replyTo?.messageId,
      replyToPreview: _replyTo?.content,
      createdAt: DateTime.now(),
    );
    setState(() => _replyTo = null);
    await ref.read(chatRepositoryProvider).sendMessage(widget.chatId, msg);
  }

  Future<void> _sendImage() async {
    final uid = ref.read(authRepositoryProvider).currentUser?.uid;
    if (uid == null) return;
    final picked = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (picked == null) return;

    final url = await ref.read(storageServiceProvider).uploadFile(
          file: File(picked.path),
          folder: 'chats/${widget.chatId}',
        );
    final msg = MessageModel(
      messageId: '',
      senderId: uid,
      type: 'image',
      content: 'Photo',
      mediaUrl: url,
      createdAt: DateTime.now(),
    );
    await ref.read(chatRepositoryProvider).sendMessage(widget.chatId, msg);
  }

  @override
  Widget build(BuildContext context) {
    final uid = ref.watch(authRepositoryProvider).currentUser?.uid ?? '';
    final messagesStream = ref.watch(chatRepositoryProvider).watchMessages(widget.chatId);

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        actions: [
          IconButton(
            icon: const Icon(Icons.call_rounded),
            onPressed: () => context.push('/call/${widget.chatId}', extra: false),
          ),
          IconButton(
            icon: const Icon(Icons.videocam_rounded),
            onPressed: () => context.push('/call/${widget.chatId}', extra: true),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: StreamBuilder<List<MessageModel>>(
              stream: messagesStream,
              builder: (context, snap) {
                final msgs = snap.data ?? [];
                return ListView.builder(
                  reverse: true,
                  padding: const EdgeInsets.all(14),
                  itemCount: msgs.length,
                  itemBuilder: (context, i) {
                    final m = msgs[i];
                    final isMe = m.senderId == uid;
                    return Align(
                      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
                      child: GestureDetector(
                        onLongPress: () => setState(() => _replyTo = m),
                        child: Container(
                          margin: const EdgeInsets.symmetric(vertical: 4),
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                          constraints: BoxConstraints(
                            maxWidth: MediaQuery.of(context).size.width * 0.75,
                          ),
                          decoration: BoxDecoration(
                            color: isMe
                                ? ChatraColors.neonPurple
                                : Theme.of(context).colorScheme.surface,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (m.replyToPreview != null)
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 4),
                                  child: Text(
                                    'Replying to: ${m.replyToPreview}',
                                    style: const TextStyle(fontSize: 11, color: Colors.white70),
                                  ),
                                ),
                              if (m.type == 'image' && m.mediaUrl != null)
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(10),
                                  child: Image.network(m.mediaUrl!, height: 180, fit: BoxFit.cover),
                                )
                              else
                                Text(
                                  m.content,
                                  style: TextStyle(
                                    color: isMe ? Colors.white : null,
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
          if (_replyTo != null)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              color: Theme.of(context).colorScheme.surface,
              child: Row(
                children: [
                  Expanded(child: Text('Replying to: ${_replyTo!.content}', maxLines: 1)),
                  IconButton(
                    icon: const Icon(Icons.close, size: 18),
                    onPressed: () => setState(() => _replyTo = null),
                  ),
                ],
              ),
            ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(8, 6, 8, 8),
              child: Row(
                children: [
                  IconButton(icon: const Icon(Icons.photo_rounded), onPressed: _sendImage),
                  Expanded(
                    child: TextField(
                      controller: _msgController,
                      decoration: InputDecoration(
                        hintText: 'Message...',
                        filled: true,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(24),
                          borderSide: BorderSide.none,
                        ),
                        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                      ),
                    ),
                  ),
                  const SizedBox(width: 6),
                  CircleAvatar(
                    backgroundColor: ChatraColors.neonPurple,
                    child: IconButton(
                      icon: const Icon(Icons.send_rounded, color: Colors.white, size: 20),
                      onPressed: _sendText,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
