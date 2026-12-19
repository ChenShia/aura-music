import 'package:flutter/material.dart';

import '../models/song.dart';
import '../theme/glass.dart';

/// 封面图：网络失败时显示渐变占位，避免破图。
class CoverImage extends StatelessWidget {
  final String url;
  final double size;
  final BorderRadius radius;
  final Color seed;

  const CoverImage({
    super.key,
    required this.url,
    this.size = 56,
    this.radius = const BorderRadius.all(Radius.circular(10)),
    this.seed = GlassTheme.tint,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: radius,
      child: SizedBox(
        width: size,
        height: size,
        child: url.isEmpty
            ? _placeholder()
            : Image.network(
                url,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => _placeholder(),
                loadingBuilder: (context, child, progress) {
                  if (progress == null) return child;
                  return _placeholder();
                },
              ),
      ),
    );
  }

  Widget _placeholder() => Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [seed.withValues(alpha: 0.8), Colors.black45],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: const Icon(Icons.music_note, color: Colors.white70, size: 28),
      );
}

/// 区块标题（标题 + 副标题 + 更多）
class SectionHeader extends StatelessWidget {
  final String title;
  final String? subtitle;
  final VoidCallback? onMore;

  const SectionHeader({super.key, required this.title, this.subtitle, this.onMore});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                if (subtitle != null)
                  const SizedBox(height: 2),
                if (subtitle != null)
                  Text(
                    subtitle!,
                    style: const TextStyle(
                      color: GlassTheme.textSecondary,
                      fontSize: 12,
                    ),
                  ),
              ],
            ),
          ),
          if (onMore != null)
            GlassCircleButton(
              icon: Icons.arrow_forward_ios_rounded,
              size: 34,
              onTap: onMore,
            ),
        ],
      ),
    );
  }
}

/// 歌曲列表行
class SongTile extends StatelessWidget {
  final Song song;
  final int index;
  final bool playing;
  final bool favorite;
  final VoidCallback onTap;
  final VoidCallback? onFavorite;

  const SongTile({
    super.key,
    required this.song,
    required this.index,
    required this.playing,
    required this.favorite,
    required this.onTap,
    this.onFavorite,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
      leading: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: 22,
            child: playing
                ? const Icon(Icons.equalizer, color: Colors.greenAccent, size: 16)
                : Text(
                    '${index + 1}',
                    style: const TextStyle(color: GlassTheme.textSecondary),
                  ),
          ),
          const SizedBox(width: 8),
          CoverImage(url: song.coverUrl, size: 48),
        ],
      ),
      title: Text(
        song.title,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          color: playing ? Colors.greenAccent : Colors.white,
          fontWeight: FontWeight.w600,
        ),
      ),
      subtitle: Text(
        '${song.artist} — ${song.album}',
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(color: GlassTheme.textSecondary, fontSize: 12),
      ),
      trailing: IconButton(
        icon: Icon(
          favorite ? Icons.favorite : Icons.favorite_border,
          color: favorite ? GlassTheme.pink : GlassTheme.textSecondary,
        ),
        onPressed: onFavorite,
      ),
      onTap: onTap,
    );
  }
}
