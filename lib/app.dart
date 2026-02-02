import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:imposter_who/core/theme/app_theme.dart';
import 'package:imposter_who/features/game/presentation/discussion_screen.dart';
import 'package:imposter_who/features/game/presentation/player_card_screen.dart';
import 'package:imposter_who/features/game/presentation/reveal_screen.dart';
import 'package:imposter_who/features/home/presentation/home_screen.dart';
import 'package:imposter_who/features/online/presentation/create_room_screen.dart';
import 'package:imposter_who/features/online/presentation/join_room_screen.dart';
import 'package:imposter_who/features/online/presentation/lobby_screen.dart';
import 'package:imposter_who/features/online/presentation/online_game_screen.dart';
import 'package:imposter_who/features/online/presentation/online_menu_screen.dart';
import 'package:imposter_who/features/settings/presentation/settings_screen.dart';
import 'package:imposter_who/l10n/app_localizations.dart';
import 'package:imposter_who/shared/providers/locale_provider.dart';

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(path: '/', builder: (context, state) => const HomeScreen()),
      GoRoute(
        path: '/player-card',
        builder: (context, state) => const PlayerCardScreen(),
      ),
      GoRoute(
        path: '/discussion',
        builder: (context, state) => const DiscussionScreen(),
      ),
      GoRoute(
        path: '/reveal',
        builder: (context, state) => const RevealScreen(),
      ),
      GoRoute(
        path: '/settings',
        builder: (context, state) => const SettingsScreen(),
      ),
      GoRoute(
        path: '/online',
        builder: (context, state) => const OnlineMenuScreen(),
      ),
      GoRoute(
        path: '/online/create',
        builder: (context, state) => const CreateRoomScreen(),
      ),
      GoRoute(
        path: '/online/join',
        builder: (context, state) => const JoinRoomScreen(),
      ),
      GoRoute(
        path: '/online/lobby',
        builder: (context, state) => const LobbyScreen(),
      ),
      GoRoute(
        path: '/online/game',
        builder: (context, state) => const OnlineGameScreen(),
      ),
    ],
  );
});

class App extends ConsumerWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);
    final locale = ref.watch(localeProvider);

    return MaterialApp.router(
      title: "Who's the Liar?",
      theme: AppTheme.lightTheme,
      routerConfig: router,
      debugShowCheckedModeBanner: false,
      locale: locale,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [Locale('en'), Locale('tr')],
    );
  }
}
