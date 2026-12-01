import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'config/router/app_router.dart';
import 'core/constants/app_constants.dart';
import 'core/theme/chatra_theme.dart';
import 'providers/app_providers.dart';
import 'services/firebase_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await FirebaseService.initialize();
  runApp(const ProviderScope(child: ChatraApp()));
}

class ChatraApp extends ConsumerWidget {
  const ChatraApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);
    return MaterialApp.router(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: ChatraTheme.lightTheme,
      darkTheme: ChatraTheme.darkTheme,
      themeMode: themeMode,
      routerConfig: appRouter,
    );
  }
}
