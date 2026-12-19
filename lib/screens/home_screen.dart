import 'package:flutter/material.dart';

import '../data/mock_data.dart';
import '../state/app_state.dart';
import '../theme/glass.dart';
import '../widgets/common.dart';

class HomeScreen extends StatelessWidget {
  final AppState state;

  const HomeScreen({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        const SliverToBoxAdapter(child: SizedBox(height: 16)),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      '聆听',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 30,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    Text(
                      '你的声音，随你而动',
                      style: TextStyle(color: GlassTheme.textSecondary, fontSize: 13),
                    ),
                  ],
                ),
                GlassCircleButton(
                  icon: Icons.tune_rounded,
                  onTap: () => Navigator.of(context).pushNamed('/settings'),
                ),
              ],
            ),
          ),
        ),
        const SliverToBoxAdapter(child: SizedBox(height: 18)),
        const SliverToBoxAdapter(child: _CoverFlow()),
        const SliverToBoxAdapter(child: SizedBox(height: 6)),
        const SectionHeader(title: '为你精选', subtitle: '精选歌单 · 点击播放'),
        SliverToBoxAdapter(child: _PlaylistRow(state: state)),
        const SectionHeader(title: '最近常听', subtitle: '根据演示数据生成'),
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

class _CoverFlow extends StatelessWidget {
  const _CoverFlow();

  @override
  Widget build(BuildContext context) {
    final height = 170.0;
    return SizedBox(
      height: height,
      child: PageView.builder(
        controller: PageController(viewportFraction: 0.56),
        itemCount: DemoData.playlists.length,
        itemBuilder: (context, i) {
          final pl = DemoData.playlists[i];
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(GlassTheme.radiusL),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(
                    pl.coverUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, _) => Container(
                      decoration: BoxDecoration(
                        gradient: GlassTheme.heroGradient(
                          Colors.teal.shade700,
                        ),
                      ),
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withValues(alpha: 0.75),
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    left: 16,
                    bottom: 16,
                    right: 16,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          pl.name,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          pl.description,
                          maxLines: 1,
                          style: const TextStyle(
                            color: GlassTheme.textSecondary,
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _PlaylistRow extends StatelessWidget {
  final AppState state;
  const _PlaylistRow({required this.state});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 118,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        scrollDirection: Axis.horizontal,
        itemCount: DemoData.playlists.length,
        separatorBuilder: (_, _) => const SizedBox(width: 14),
        itemBuilder: (context, i) {
          final pl = DemoData.playlists[i];
          return SizedBox(
            width: 104,
            child: GestureDetector(
              onTap: () {
                final first = DemoData.byId(pl.songIds.first);
                state.play(first);
              },
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CoverImage(
                    url: pl.coverUrl,
                    size: 96,
                    radius: BorderRadius.circular(GlassTheme.radiusM),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    pl.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
