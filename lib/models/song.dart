/// 歌曲数据模型 —— 与音源无关的核心实体。
class Song {
  final String id;
  final String title;
  final String artist;
  final String album;
  final String coverUrl;
  final String? audioUrl;
  final Duration duration;
  final String sourceId;
  final int? year;
  final String? lyric;

  const Song({
    required this.id,
    required this.title,
    required this.artist,
    required this.album,
    required this.coverUrl,
    this.audioUrl,
    this.duration = const Duration(minutes: 3),
    this.sourceId = 'demo',
    this.year,
    this.lyric,
  });

  Song copyWith({String? audioUrl, String? lyric}) => Song(
        id: id,
        title: title,
        artist: artist,
        album: album,
        coverUrl: coverUrl,
        audioUrl: audioUrl ?? this.audioUrl,
        duration: duration,
        sourceId: sourceId,
        year: year,
        lyric: lyric ?? this.lyric,
      );
}

/// 歌词行（逐行 / 逐字）
class LyricLine {
  final Duration time;
  final String text;
  final String? translation;

  const LyricLine({required this.time, required this.text, this.translation});
}

/// 歌单
class Playlist {
  final String id;
  final String name;
  final String description;
  final String coverUrl;
  final List<String> songIds;
  final String sourceId;

  const Playlist({
    required this.id,
    required this.name,
    required this.description,
    required this.coverUrl,
    required this.songIds,
    this.sourceId = 'demo',
  });
}
