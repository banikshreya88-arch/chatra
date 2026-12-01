import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/chatra_colors.dart';
import '../../../core/utils/date_formatter.dart';
import '../../../providers/app_providers.dart';

class ChatsScreen extends ConsumerWidget {
  const ChatsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final chatsAsync = ref.watch(userChatsProvider);
    final currentUid = ref.watch(authRepositoryProvider).currentUser?.uid ?? '';
    final theme = Theme.of(context);

    return chatsAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (err, _) => Center(child: Text('Error loading chats: $err')),
      data: (chats) {
        if (chats.isEmpty) {
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.chat_bubble_outline_rounded, size: 56, color: ChatraColors.neonPurple),
                const SizedBox(height: 12),
                Text('No conversations yet', style: theme.textTheme.titleMedium),
                const SizedBox(height: 6),
                Text('Tap the edit button below to start chatting!', style: theme.textTheme.bodyMedium),
              ],
            ),
          );
        }

        return ListView.separated(
          padding: const EdgeInsets.only(bottom: 88),
          itemCount: chats.length,
          separatorBuilder: (_, __) => Divider(height: 1, indent: 80, color: theme.dividerColor),
          itemBuilder: (context, index) {
            final chat = chats[index];
            final unread = chat.unreadCounts[currentUid] ?? 0;
            final isMuted = chat.mutedBy.contains(currentUid);
            final title = chat.type == 'group' ? (chat.groupName ?? 'Group Chat') : 'Chat';

            return ListTile(
              onTap: () => context.push('/chat/${chat.chatId}', extra: title),
              leading: CircleAvatar(
                radius: 26,
                backgroundColor: ChatraColors.neonPurple.withValues(alpha: 0.2),
                child: Icon(
                  chat.type == 'group' ? Icons.groups_rounded : Icons.person_rounded,
                  color: ChatraColors.neonPurple,
                ),
              ),
              title: Text(title, style: theme.textTheme.titleMedium),
              subtitle: Text(
                chat.lastMessageText,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.bodyMedium,
              ),
              trailing: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(DateFormatter.chatTime(chat.updatedAt), style: theme.textTheme.labelMedium),
                  const SizedBox(height: 6),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (isMuted) const Icon(Icons.notifications_off_outlined, size: 16),
                      if (unread > 0)
                        Container(
                          margin: const EdgeInsets.only(left: 6),
                          padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                          decoration: BoxDecoration(
                            color: ChatraColors.unreadEmerald,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            '$unread',
                            style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w700),
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
