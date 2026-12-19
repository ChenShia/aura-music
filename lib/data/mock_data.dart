import '../models/song.dart';

/// 演示数据。仅用于界面预览，不冒充真实音源结果。
/// 真实歌曲/封面/音频由 [MusicSource] 提供。
class DemoData {
  static const List<Song> songs = [
    Song(
      id: 'd1',
      title: 'Midnight City',
      artist: 'M83',
      album: 'Hurry Up, We’re Dreaming',
      coverUrl: 'https://picsum.photos/seed/aura1/600/600',
      duration: Duration(minutes: 4, seconds: 3),
      year: 2011,
      lyric: '[00:00.00]Midnight city\n[00:03.00]I wait for the night\n[00:06.00]The city is my church',
    ),
    Song(
      id: 'd2',
      title: 'Nightcall',
      artist: 'Kavinsky',
      album: 'OutRun',
      coverUrl: 'https://picsum.photos/seed/aura2/600/600',
      duration: Duration(minutes: 4, seconds: 18),
      year: 2010,
    ),
    Song(
      id: 'd3',
      title: 'Sunset Lover',
      artist: 'Petit Biscuit',
      album: 'Petit Biscuit',
      coverUrl: 'https://picsum.photos/seed/aura3/600/600',
      duration: Duration(minutes: 3, seconds: 39),
      year: 2015,
    ),
    Song(
      id: 'd4',
      title: 'Tadow',
      artist: 'Masego & FKJ',
      album: 'Tadow',
      coverUrl: 'https://picsum.photos/seed/aura4/600/600',
      duration: Duration(minutes: 5, seconds: 2),
      year: 2017,
    ),
    Song(
      id: 'd5',
      title: 'Weightless',
      artist: 'Marconi Union',
      album: 'Ambient Transmissions',
      coverUrl: 'https://picsum.photos/seed/aura5/600/600',
      duration: Duration(minutes: 8, seconds: 9),
      year: 2011,
    ),
    Song(
      id: 'd6',
      title: 'Aurora',
      artist: 'Ólafur Arnalds',
      album: 'Living Room Songs',
      coverUrl: 'https://picsum.photos/seed/aura6/600/600',
      duration: Duration(minutes: 4, seconds: 44),
      year: 2011,
    ),
    Song(
      id: 'd7',
      title: 'Bloom',
      artist: 'The Paper Kites',
      album: 'Twelvefour',
      coverUrl: 'https://picsum.photos/seed/aura7/600/600',
      duration: Duration(minutes: 3, seconds: 56),
      year: 2013,
    ),
    Song(
      id: 'd8',
      title: 'Kodama',
      artist: 'Nils Frahm',
      album: 'Spaces',
      coverUrl: 'https://picsum.photos/seed/aura8/600/600',
      duration: Duration(minutes: 6, seconds: 12),
      year: 2013,
    ),
  ];

  static const List<Playlist> playlists = [
    Playlist(
      id: 'p1',
      name: '深夜驾驶',
      description: '霓虹、合成器与无尽公路',
      coverUrl: 'https://picsum.photos/seed/pl1/600/600',
      songIds: ['d1', 'd2', 'd3'],
    ),
    Playlist(
      id: 'p2',
      name: '专注氛围',
      description: '低干扰的环境音乐',
      coverUrl: 'https://picsum.photos/seed/pl2/600/600',
      songIds: ['d5', 'd6', 'd8'],
    ),
    Playlist(
      id: 'p3',
      name: '清晨的第一缕光',
      description: '温柔地开始新的一天',
      coverUrl: 'https://picsum.photos/seed/pl3/600/600',
      songIds: ['d7', 'd4', 'd3'],
    ),
  ];

  static Song byId(String id) =>
      songs.firstWhere((s) => s.id == id, orElse: () => songs.first);
}
