import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/call_model.dart';
import '../models/chat_model.dart';
import '../models/status_model.dart';
import '../models/user_model.dart';
import '../repositories/auth_repository.dart';
import '../repositories/call_repository.dart';
import '../repositories/chat_repository.dart';
import '../repositories/group_repository.dart';
import '../repositories/security_repository.dart';
import '../repositories/status_repository.dart';
import '../services/storage_service.dart';

class ThemeModeNotifier extends Notifier<ThemeMode> {
  @override
  ThemeMode build() => ThemeMode.dark;
  void toggleTheme() =>
      state = state == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
}

final themeModeProvider = NotifierProvider<ThemeModeNotifier, ThemeMode>(
  ThemeModeNotifier.new,
);

final authRepositoryProvider = Provider<AuthRepository>((_) => FirebaseAuthRepository());
final chatRepositoryProvider = Provider<ChatRepository>((_) => FirebaseChatRepository());
final groupRepositoryProvider = Provider<GroupRepository>((_) => GroupRepository());
final statusRepositoryProvider = Provider<StatusRepository>((_) => StatusRepository());
final callRepositoryProvider = Provider<CallRepository>((_) => CallRepository());
final securityRepositoryProvider = Provider<SecurityRepository>((_) => SecurityRepository());
final storageServiceProvider = Provider<StorageService>((_) => StorageService());

final authStateProvider = StreamProvider<User?>((ref) {
  return ref.watch(authRepositoryProvider).authStateChanges();
});

final currentUserProfileProvider = FutureProvider<UserModel?>((ref) async {
  final user = ref.watch(authStateProvider).valueOrNull;
  if (user == null) return null;
  return ref.watch(authRepositoryProvider).getUserProfile(user.uid);
});

final userChatsProvider = StreamProvider<List<ChatModel>>((ref) {
  final user = ref.watch(authStateProvider).valueOrNull;
  if (user == null) return const Stream.empty();
  return ref.watch(chatRepositoryProvider).watchUserChats(user.uid);
});

final activeStatusesProvider = StreamProvider<List<StatusModel>>((ref) {
  return ref.watch(statusRepositoryProvider).watchActiveStatuses();
});

final callHistoryProvider = StreamProvider<List<CallModel>>((ref) {
  final user = ref.watch(authStateProvider).valueOrNull;
  if (user == null) return const Stream.empty();
  return ref.watch(callRepositoryProvider).watchCallHistory(user.uid);
});
