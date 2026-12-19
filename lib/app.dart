import 'package:flutter/material.dart';

import 'screens/home_screen.dart';
import 'screens/library_screen.dart';
import 'screens/now_playing_screen.dart';
import 'screens/search_screen.dart';
import 'screens/settings_screen.dart';
import 'state/app_state.dart';
import 'theme/glass.dart';
import 'widgets/mini_player.dart';

class AuraApp extends StatelessWidget {
  final AppState state;

  const AuraApp({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        colorScheme: ColorScheme.dark(
          primary: GlassTheme.tint,
          secondary: GlassTheme.pink,
          surface: const Color(0xFF101014),
        ),
        scaffoldBackgroundColor: const Color(0xFF08080C),
        useMaterial3: true,
      ),
      routes: {
        '/settings': (_) => const SettingsScreen(),
      },
      home: _Shell(state: state),
    );
  }
}

class _Shell extends StatefulWidget {
  final AppState state;
  const _Shell({required this.state});

  @override
  State<_Shell> createState() => _ShellState();
}

class _ShellState extends State<_Shell> {
  @override
  Widget build(BuildContext context) {
    final state = widget.state;

    return AnimatedBuilder(
      animation: state,
      builder: (context, _) {
        return Scaffold(
          body: Stack(
            fit: StackFit.expand,
            children: [
              // 背景氛围光
              Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Color(0xFF152036), Color(0xFF08080C)],
                  ),
                ),
              ),
              IndexedStack(
                index: state.tab,
                children: [
                  HomeScreen(state: state),
                  SearchScreen(state: state),
                  LibraryScreen(state: state),
                  const ExplorePlaceholder(),
                ],
              ),
              // 迷你播放条 + 底部导航
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (state.current != null && !state.playerExpanded)
                      MiniPlayer(
                        state: state,
                        onExpand: () => _openNowPlaying(context, state),
                      ),
                    _BottomNav(state: state),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _openNowPlaying(BuildContext context, AppState state) {
    state.playerExpanded = true;
    Navigator.of(context).push(
      PageRouteBuilder(
        fullscreenDialog: true,
        transitionDuration: const Duration(milliseconds: 380),
        pageBuilder: (_, _, _) => NowPlayingScreen(state: state),
      ),
    ).then((_) => state.playerExpanded = false);
  }
}

class _BottomNav extends StatelessWidget {
  final AppState state;
  const _BottomNav({required this.state});

  @override
  Widget build(BuildContext context) {
    const items = <IconData>[
      Icons.home_rounded,
      Icons.search_rounded,
      Icons.library_music_rounded,
      Icons.explore_rounded,
    ];

    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 0, 12, 10),
      child: GlassContainer(
        height: 62,
        radius: GlassTheme.radiusL,
        color: GlassTheme.surfaceStrong,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: List.generate(items.length, (i) {
            final active = state.tab == i;
            return GestureDetector(
              onTap: () => state.tab = i,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 220),
                padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 8),
                decoration: BoxDecoration(
                  color: active
                      ? GlassTheme.tint.withValues(alpha: 0.28)
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(GlassTheme.radiusM),
                ),
                child: Icon(
                  items[i],
                  color: active ? Colors.white : GlassTheme.textSecondary,
                  size: 24,
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}

/// 探索页的轻量包装（真正实现见 library_screen.dart 中的 ExploreScreen）
class ExplorePlaceholder extends StatelessWidget {
  const ExplorePlaceholder({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: Future.value(true),
      builder: (context, snapshot) {
        if (!snapshot.hasData) return const SizedBox.shrink();
        return _ExploreBody();
      },
    );
  }
}

class _ExploreBody extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: GlassContainer(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.explore_rounded,
                  color: GlassTheme.textSecondary, size: 40),
              const SizedBox(height: 12),
              const Text(
                '探索',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                '音源与账号接入点位于「设置」。\n'
                '洛雪音源脚本与网易云同步的扩展点已预留。',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: GlassTheme.textSecondary,
                  fontSize: 12,
                  height: 1.6,
                ),
              ),
              const SizedBox(height: 18),
              GlassCircleButton(
                icon: Icons.settings_rounded,
                onTap: () => Navigator.of(context).pushNamed('/settings'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
