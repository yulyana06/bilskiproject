import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'screen/home_screen.dart';
import 'screen/flashcards_screen.dart';
import 'screen/words_screen.dart';
import 'screen/settings_screen.dart';

final router = GoRouter(
  initialLocation: '/cards',
  routes: [
    ShellRoute(
      builder: (context, state, child) {
        return HomeScreen(child: child);
      },
      routes: [
        GoRoute(
          path: '/cards',
          builder: (_, __) => const FlashcardsScreen(),
        ),
        GoRoute(
          path: '/words',
          builder: (_, __) => const WordsScreen(),
        ),
        GoRoute(
          path: '/settings',
          builder: (_, __) => const SettingsScreen(),
        ),
      ],
    ),
  ],
);
