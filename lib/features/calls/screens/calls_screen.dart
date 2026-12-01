import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/chatra_colors.dart';
import '../../../core/utils/date_formatter.dart';
import '../../../providers/app_providers.dart';

class CallsScreen extends ConsumerWidget {
  const CallsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final callsAsync = ref.watch(callHistoryProvider);
    return callsAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => Center(child: Text('Error: $e')),
      data: (calls) {
        if (calls.isEmpty) {
          return const Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.call_rounded, size: 56, color: ChatraColors.cyanGlow),
                SizedBox(height: 12),
                Text('No recent calls'),
              ],
            ),
          );
        }
        return ListView.builder(
          itemCount: calls.length,
          itemBuilder: (context, i) {
            final c = calls[i];
            return ListTile(
              leading: CircleAvatar(
                backgroundColor: ChatraColors.cyanGlow.withValues(alpha: 0.2),
                child: Icon(
                  c.type == 'video' ? Icons.videocam_rounded : Icons.call_rounded,
                  color: ChatraColors.cyanGlow,
                ),
              ),
              title: Text(c.callerName),
              subtitle: Text('${c.status.toUpperCase()} • ${DateFormatter.chatTime(c.createdAt)}'),
            );
          },
        );
      },
    );
  }
}
