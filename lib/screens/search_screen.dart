import 'package:flutter/material.dart';

import '../data/mock_data.dart';
import '../models/song.dart';
import '../sources/demo_source.dart';
import '../state/app_state.dart';
import '../theme/glass.dart';
import '../widgets/common.dart';

class SearchScreen extends StatefulWidget {
  final AppState state;
  const SearchScreen({super.key, required this.state});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _controller = TextEditingController();
  final _source = DemoSource();
  List<Song> _results = DemoData.songs;

  void _onChanged(String value) async {
    final results = await _source.search(value);
    if (mounted) setState(() => _results = results);
  }

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
            child: GlassContainer(
              height: 48,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: TextField(
                controller: _controller,
                onChanged: _onChanged,
                style: const TextStyle(color: Colors.white),
                decoration: const InputDecoration(
                  hintText: '搜索歌曲、歌手、专辑',
                  hintStyle: TextStyle(color: GlassTheme.textSecondary),
                  border: InputBorder.none,
                  icon: Icon(Icons.search, color: GlassTheme.textSecondary),
                ),
              ),
            ),
          ),
        ),
        const SectionHeader(title: '搜索结果', subtitle: '演示音源本地检索'),
        SliverList(
          delegate: SliverChildBuilderDelegate(
            (context, i) {
              final song = _results[i];
              return SongTile(
                song: song,
                index: i,
                playing: widget.state.current?.id == song.id && widget.state.isPlaying,
                favorite: widget.state.isFavorite(song.id),
                onTap: () => widget.state.play(song),
                onFavorite: () => widget.state.toggleFavorite(song.id),
              );
            },
            childCount: _results.length,
          ),
        ),
        const SliverToBoxAdapter(child: SizedBox(height: 90)),
      ],
    );
  }
}
