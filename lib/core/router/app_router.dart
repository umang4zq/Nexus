import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../features/auth/presentation/login_screen.dart';
import '../../features/auth/presentation/register_screen.dart';
import '../../features/shell/shell_screen.dart';
import '../../features/feed/presentation/feed_screen.dart';
import '../../features/feed/presentation/post_detail_screen.dart';
import '../../features/feed/presentation/create_post_screen.dart';
import '../../features/vault/presentation/vault_screen.dart';
import '../../features/vault/presentation/add_prompt_screen.dart';
import '../../features/vault/presentation/add_bookmark_screen.dart';
import '../../features/finance/presentation/finance_screen.dart';
import '../../features/finance/presentation/add_expense_screen.dart';
import '../../features/ai/presentation/ai_screen.dart';
import '../../features/browser/presentation/browser_screen.dart';
import '../../features/profile/presentation/profile_screen.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/login',
    routes: [
      GoRoute(path: '/login',     builder: (_, __) => const LoginScreen()),
      GoRoute(path: '/register',  builder: (_, __) => const RegisterScreen()),

      ShellRoute(
        builder: (context, state, child) => ShellScreen(child: child),
        routes: [
          GoRoute(path: '/feed',     builder: (_, __) => const FeedScreen()),
          GoRoute(path: '/vault',    builder: (_, __) => const VaultScreen()),
          GoRoute(path: '/finance',  builder: (_, __) => const FinanceScreen()),
          GoRoute(path: '/ai',       builder: (_, __) => const AiScreen()),
          GoRoute(path: '/profile',  builder: (_, __) => const ProfileScreen()),
        ],
      ),

      // Standalone routes (no bottom nav)
      GoRoute(
        path: '/feed/post/:id',
        builder: (_, state) => PostDetailScreen(postId: state.pathParameters['id']!),
      ),
      GoRoute(path: '/feed/create',       builder: (_, __) => const CreatePostScreen()),
      GoRoute(path: '/vault/add-prompt',  builder: (_, __) => const AddPromptScreen()),
      GoRoute(path: '/vault/add-bookmark',builder: (_, __) => const AddBookmarkScreen()),
      GoRoute(path: '/finance/add',       builder: (_, __) => const AddExpenseScreen()),
      GoRoute(
        path: '/browser',
        builder: (_, state) => BrowserScreen(url: state.uri.queryParameters['url'] ?? ''),
      ),
    ],
  );
});
