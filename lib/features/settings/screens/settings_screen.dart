import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/chatra_colors.dart';
import '../../../providers/app_providers.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);
    final isDark = themeMode == ThemeMode.dark;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        SwitchListTile(
          secondary: const Icon(Icons.dark_mode_rounded, color: ChatraColors.neonPurple),
          title: const Text('Dark Mode'),
          subtitle: Text(isDark ? 'Neon Dark Theme Active' : 'Clean Light Theme Active'),
          value: isDark,
          onChanged: (_) => ref.read(themeModeProvider.notifier).toggleTheme(),
        ),
        const Divider(),
        ListTile(
          leading: const Icon(Icons.logout_rounded, color: ChatraColors.royalGold),
          title: const Text('Sign Out'),
          onTap: () async {
            await ref.read(authRepositoryProvider).signOut();
            if (context.mounted) context.go('/login');
          },
        ),
        ListTile(
          leading: const Icon(Icons.delete_forever_rounded, color: ChatraColors.dangerRed),
          title: const Text('Delete Account'),
          onTap: () async {
            await ref.read(authRepositoryProvider).deleteAccount();
            if (context.mounted) context.go('/login');
          },
        ),
      ],
    );
  }
}
