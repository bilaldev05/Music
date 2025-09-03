class Song {
  final String trackName;
  final String artistName;
  final String albumName;
  final String artworkUrl;
  final String previewUrl; // 👈 new

  Song({
    required this.trackName,
    required this.artistName,
    required this.albumName,
    required this.artworkUrl,
    required this.previewUrl,
  });

  factory Song.fromJson(Map<String, dynamic> json) {
    return Song(
      trackName: json['trackName'] ?? 'Unknown Track',
      artistName: json['artistName'] ?? 'Unknown Artist',
      albumName: json['collectionName'] ?? 'Unknown Album',
      artworkUrl:
          json['artworkUrl100'] ??
          'https://via.placeholder.com/100x100.png?text=No+Image',
      previewUrl: json['previewUrl'] ?? '', // might be empty
    );
  }
}
