import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../features/authentication/screens/otp_verification_screen.dart';
import '../../features/authentication/screens/phone_login_screen.dart';
import '../../features/authentication/screens/profile_setup_screen.dart';
import '../../features/authentication/screens/splash_screen.dart';
import '../../features/calls/screens/active_call_screen.dart';
import '../../features/calls/screens/calls_screen.dart';
import '../../features/chat/screens/chat_room_screen.dart';
import '../../features/chat/screens/chats_screen.dart';
import '../../features/communities/screens/communities_screen.dart';
import '../../features/contacts/screens/contacts_screen.dart';
import '../../features/home/screens/home_shell_screen.dart';
import '../../features/settings/screens/settings_screen.dart';
import '../../features/status/screens/create_status_screen.dart';
import '../../features/status/screens/updates_screen.dart';

final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>();

final GoRouter appRouter = GoRouter(
  navigatorKey: _rootNavigatorKey,
  initialLocation: '/splash',
  routes: [
    GoRoute(path: '/splash', builder: (_, __) => const SplashScreen()),
    GoRoute(path: '/login', builder: (_, __) => const PhoneLoginScreen()),
    GoRoute(
      path: '/otp',
      builder: (_, state) {
        final extra = state.extra as Map<String, String>;
        return OtpVerificationScreen(
          verificationId: extra['verificationId']!,
          phone: extra['phone']!,
        );
      },
    ),
    GoRoute(path: '/profile-setup', builder: (_, __) => const ProfileSetupScreen()),
    GoRoute(
      path: '/chat/:chatId',
      builder: (_, state) => ChatRoomScreen(
        chatId: state.pathParameters['chatId']!,
        title: (state.extra as String?) ?? 'Chat',
      ),
    ),
    GoRoute(
      path: '/call/:callId',
      builder: (_, state) => ActiveCallScreen(
        callId: state.pathParameters['callId']!,
        isVideo: (state.extra as bool?) ?? false,
      ),
    ),
    GoRoute(path: '/create-status', builder: (_, __) => const CreateStatusScreen()),
    GoRoute(path: '/communities', builder: (_, __) => const CommunitiesScreen()),
    GoRoute(path: '/contacts', builder: (_, __) => const ContactsScreen()),
    StatefulShellRoute.indexedStack(
      builder: (_, __, shell) => HomeShellScreen(navigationShell: shell),
      branches: [
        StatefulShellBranch(routes: [
          GoRoute(path: '/chats', builder: (_, __) => const ChatsScreen()),
        ]),
        StatefulShellBranch(routes: [
          GoRoute(path: '/updates', builder: (_, __) => const UpdatesScreen()),
        ]),
        StatefulShellBranch(routes: [
          GoRoute(path: '/calls', builder: (_, __) => const CallsScreen()),
        ]),
        StatefulShellBranch(routes: [
          GoRoute(path: '/settings', builder: (_, __) => const SettingsScreen()),
        ]),
      ],
    ),
  ],
);
