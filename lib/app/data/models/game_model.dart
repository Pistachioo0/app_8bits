class GameModel {
  final int id;
  final String title;
  final String thumbnail;
  final String genre;
  final String platform;
  final String description;

  GameModel({
    required this.id,
    required this.title,
    required this.thumbnail,
    required this.genre,
    required this.platform,
    required this.description,
  });

  factory GameModel.fromJson(Map<String, dynamic> json) {
    return GameModel(
      id: json['id'] ?? 0,
      title: json['title'] ?? 'Unknown Game',
      thumbnail: json['thumbnail'] ?? '',
      genre: json['genre'] ?? 'Game',
      platform: json['platform'] ?? 'PC',
      description: json['short_description'] ?? 'No description.',
    );
  }
}
