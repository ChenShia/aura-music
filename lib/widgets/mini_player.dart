import 'package:flutter/material.dart';

import '../state/app_state.dart';
import '../theme/glass.dart';
import 'common.dart';

/// 悬浮迷你播放条：玻璃材质、点击放大为正在播放页。
class MiniPlayer extends StatelessWidget {
  final AppState state;
  final VoidCallback onExpand;

  const MiniPlayer({
    super.key,
    required this.state,
    required this.onExpand,
  });

  @override
  Widget build(BuildContext context) {
    final song = state.current;
    if (song == null) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: GestureDetector(
        onTap: onExpand,
        child: GlassContainer(
          height: 64,
          radius: GlassTheme.radiusM,
          color: GlassTheme.surfaceStrong,
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Row(
            children: [
              CoverImage(url: song.coverUrl, size: 46),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      song.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      song.artist,
                      maxLines: 1,
                      style: const TextStyle(
                        color: GlassTheme.textSecondary,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                icon: Icon(
                  state.isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
                  color: Colors.white,
                ),
                onPressed: state.togglePlayPause,
              ),
              IconButton(
                icon: const Icon(Icons.skip_next_rounded, color: Colors.white),
                onPressed: state.next,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
