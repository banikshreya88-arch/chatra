import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/chatra_colors.dart';
import '../../../providers/app_providers.dart';

class UpdatesScreen extends ConsumerWidget {
  const UpdatesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final statusesAsync = ref.watch(activeStatusesProvider);
    final theme = Theme.of(context);

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text('24-Hour Status', style: theme.textTheme.titleLarge),
        const SizedBox(height: 12),
        ListTile(
          onTap: () => context.push('/create-status'),
          leading: CircleAvatar(
            radius: 26,
            backgroundColor: ChatraColors.neonPurple.withValues(alpha: 0.2),
            child: const Icon(Icons.add_a_photo_rounded, color: ChatraColors.neonPurple),
          ),
          title: const Text('My Status'),
          subtitle: const Text('Tap to share a 24-hour update'),
        ),
        const Divider(height: 24),
        statusesAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => Text('Error: $e'),
          data: (list) => Column(
            children: list
                .map((s) => ListTile(
                      leading: CircleAvatar(
                        backgroundColor: Color(s.bgColorValue),
                        child: const Icon(Icons.auto_awesome, color: Colors.white),
                      ),
                      title: Text(s.username),
                      subtitle: Text(s.caption ?? s.content, maxLines: 1),
                    ))
                .toList(),
          ),
        ),
      ],
    );
  }
}
