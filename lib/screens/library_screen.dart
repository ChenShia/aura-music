import 'package:flutter/material.dart';

import '../data/mock_data.dart';
import '../state/app_state.dart';
import '../theme/glass.dart';
import '../widgets/common.dart';

class LibraryScreen extends StatelessWidget {
  final AppState state;
  const LibraryScreen({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    final favorites = DemoData.songs
        .where((s) => state.isFavorite(s.id))
        .toList();

    return CustomScrollView(
      slivers: [
        const SliverToBoxAdapter(child: SizedBox(height: 20)),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              '资料库',
              style: TextStyle(
                color: Colors.white,
                fontSize: 30,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ),
        const SectionHeader(title: '我喜欢的音乐', subtitle: '本地收藏'),
        if (favorites.isEmpty)
          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 24),
              child: GlassContainer(
                padding: EdgeInsets.all(20),
                child: Text(
                  '还没有收藏。在歌曲右侧点击爱心加入。',
                  style: TextStyle(color: GlassTheme.textSecondary),
                ),
              ),
            ),
          )
        else
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, i) {
                final song = favorites[i];
                return SongTile(
                  song: song,
                  index: i,
                  playing: state.current?.id == song.id && state.isPlaying,
                  favorite: true,
                  onTap: () => state.play(song),
                  onFavorite: () => state.toggleFavorite(song.id),
                );
              },
              childCount: favorites.length,
            ),
          ),
        SectionHeader(title: '全部歌曲', subtitle: '${DemoData.songs.length} 首 · 演示数据'),
        SliverList(
          delegate: SliverChildBuilderDelegate(
            (context, i) {
              final song = DemoData.songs[i];
              return SongTile(
                song: song,
                index: i,
                playing: state.current?.id == song.id && state.isPlaying,
                favorite: state.isFavorite(song.id),
                onTap: () => state.play(song),
                onFavorite: () => state.toggleFavorite(song.id),
              );
            },
            childCount: DemoData.songs.length,
          ),
        ),
        const SliverToBoxAdapter(child: SizedBox(height: 90)),
      ],
    );
  }
}

/// 探索页（占位：展示音源与插件入口）
class ExploreScreen extends StatelessWidget {
  final AppState state;
  const ExploreScreen({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        const SliverToBoxAdapter(child: SizedBox(height: 20)),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              '探索',
              style: TextStyle(
                color: Colors.white,
                fontSize: 30,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ),
        const SectionHeader(title: '音源与账号', subtitle: '接入洛雪音源 / 网易云同步'),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: GlassContainer(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    '当前使用内置演示音源',
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    '洛雪音源脚本与网易云登录需要 JS 引擎与真实 API 服务，'
                    '本项目已预留清晰接口，详见 README。',
                    style: TextStyle(
                      color: GlassTheme.textSecondary,
                      fontSize: 12,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 14),
                  GlassCircleButton(
                    icon: Icons.arrow_forward,
                    size: 40,
                    onTap: () => Navigator.of(context).pushNamed('/settings'),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SliverToBoxAdapter(child: SizedBox(height: 90)),
      ],
    );
  }
}
