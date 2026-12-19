import 'package:flutter/material.dart';

import '../models/song.dart';
import '../sources/demo_source.dart';
import '../state/app_state.dart';
import '../theme/glass.dart';
import '../widgets/common.dart';

String _fmt(Duration d) {
  String two(int n) => n.toString().padLeft(2, '0');
  return '${two(d.inMinutes)}:${two(d.inSeconds % 60)}';
}

class NowPlayingScreen extends StatefulWidget {
  final AppState state;
  const NowPlayingScreen({super.key, required this.state});

  @override
  State<NowPlayingScreen> createState() => _NowPlayingScreenState();
}

class _NowPlayingScreenState extends State<NowPlayingScreen> {
  bool _showLyrics = false;
  List<LyricLine> _lyrics = [];
  final _source = DemoSource();

  @override
  void initState() {
    super.initState();
    _loadLyrics();
    widget.state.addListener(_onState);
  }

  void _onState() {
    if (widget.state.current?.id != _loadedId) _loadLyrics();
  }

  String? _loadedId;

  Future<void> _loadLyrics() async {
    final song = widget.state.current;
    if (song == null) return;
    _loadedId = song.id;
    final lines = await _source.getLyric(song);
    if (mounted) setState(() => _lyrics = lines);
  }

  @override
  void dispose() {
    widget.state.removeListener(_onState);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final song = widget.state.current;
    final seed = GlassTheme.tint;

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          // 封面取色背景
          Image.network(
            song?.coverUrl ?? '',
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) =>
                Container(color: seed.withValues(alpha: 0.5)),
          ),
          // 液态渐变遮罩
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black.withValues(alpha: 0.35),
                  Colors.black.withValues(alpha: 0.65),
                  const Color(0xFF08080C),
                ],
              ),
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                _topBar(context),
                const Spacer(),
                if (!_showLyrics)
                  CoverImage(
                    url: song?.coverUrl ?? '',
                    size: 280,
                    radius: BorderRadius.circular(GlassTheme.radiusL),
                    seed: seed,
                  )
                else
                  _LyricsView(lyrics: _lyrics, state: widget.state),
                const Spacer(),
                _Controls(state: widget.state, song: song),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _topBar(BuildContext context) {
    final song = widget.state.current;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: Row(
        children: [
          GlassCircleButton(
            icon: Icons.keyboard_arrow_down_rounded,
            onTap: () => Navigator.of(context).pop(),
          ),
          Expanded(
            child: Column(
              children: [
                Text(
                  '正在播放',
                  style: const TextStyle(
                    color: GlassTheme.textSecondary,
                    fontSize: 11,
                    letterSpacing: 2,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  song?.album ?? '',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          GlassCircleButton(
            icon: _showLyrics ? Icons.album : Icons.lyrics_rounded,
            active: _showLyrics,
            onTap: () => setState(() => _showLyrics = !_showLyrics),
          ),
        ],
      ),
    );
  }
}

class _Controls extends StatelessWidget {
  final AppState state;
  final Song? song;
  const _Controls({required this.state, required this.song});

  @override
  Widget build(BuildContext context) {
    final duration = song?.duration ?? Duration.zero;
    final position = state.position > duration ? duration : state.position;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      song?.title ?? '未播放',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      song?.artist ?? '',
                      style: const TextStyle(
                        color: GlassTheme.textSecondary,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
              GlassCircleButton(
                icon: state.isFavorite(song?.id ?? '')
                    ? Icons.favorite
                    : Icons.favorite_border,
                color: state.isFavorite(song?.id ?? '')
                    ? GlassTheme.pink
                    : null,
                onTap: () {
                  if (song != null) state.toggleFavorite(song!.id);
                },
              ),
            ],
          ),
          const SizedBox(height: 18),
          SliderTheme(
            data: SliderTheme.of(context).copyWith(
              activeTrackColor: Colors.white,
              inactiveTrackColor: Colors.white24,
              thumbColor: Colors.white,
              overlayColor: Colors.white24,
              trackHeight: 3,
              thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 6),
            ),
            child: Slider(
              value: position.inSeconds.toDouble().clamp(
                    0,
                    duration.inSeconds.toDouble() == 0
                        ? 1
                        : duration.inSeconds.toDouble(),
                  ),
              max: duration.inSeconds.toDouble() == 0
                  ? 1
                  : duration.inSeconds.toDouble(),
              onChanged: (v) => state.seek(Duration(seconds: v.toInt())),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  _fmt(position),
                  style: const TextStyle(color: GlassTheme.textSecondary, fontSize: 11),
                ),
                Text(
                  _fmt(duration),
                  style: const TextStyle(color: GlassTheme.textSecondary, fontSize: 11),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              GlassCircleButton(
                icon: Icons.shuffle_rounded,
                size: 44,
                onTap: () {},
              ),
              GlassCircleButton(
                icon: Icons.skip_previous_rounded,
                size: 60,
                onTap: state.previous,
              ),
              GlassCircleButton(
                icon: state.isPlaying
                    ? Icons.pause_rounded
                    : Icons.play_arrow_rounded,
                size: 76,
                active: true,
                color: Colors.white,
                onTap: state.togglePlayPause,
              ),
              GlassCircleButton(
                icon: Icons.skip_next_rounded,
                size: 60,
                onTap: state.next,
              ),
              GlassCircleButton(
                icon: Icons.repeat_rounded,
                size: 44,
                onTap: () {},
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _LyricsView extends StatelessWidget {
  final List<LyricLine> lyrics;
  final AppState state;

  const _LyricsView({required this.lyrics, required this.state});

  @override
  Widget build(BuildContext context) {
    if (lyrics.isEmpty) {
      return const Text(
        '暂无歌词（演示音源仅提供示例歌词）',
        style: TextStyle(color: GlassTheme.textSecondary),
      );
    }
    int active = 0;
    for (var i = 0; i < lyrics.length; i++) {
      if (state.position >= lyrics[i].time) active = i;
    }

    return SizedBox(
      height: 280,
      child: ListView.builder(
        itemCount: lyrics.length,
        physics: const BouncingScrollPhysics(),
        itemBuilder: (context, i) {
          final activeLine = i == active;
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Text(
              lyrics[i].text,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: activeLine ? Colors.white : Colors.white38,
                fontSize: activeLine ? 22 : 17,
                fontWeight: activeLine ? FontWeight.w700 : FontWeight.w400,
              ),
            ),
          );
        },
      ),
    );
  }
}
