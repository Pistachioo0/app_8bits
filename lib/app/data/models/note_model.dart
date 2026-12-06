class NoteModel {
  final String id;
  final String userId;
  final int gameId;
  final String gameTitle;
  final String gameImage;
  final String personalNote;
  final DateTime createdAt;

  NoteModel({
    required this.id,
    required this.userId,
    required this.gameId,
    required this.gameTitle,
    required this.gameImage,
    required this.personalNote,
    required this.createdAt,
  });

  factory NoteModel.fromJson(Map<String, dynamic> json, String docId) {
    return NoteModel(
      id: docId,
      userId: json['userId'] ?? '',
      gameId: json['gameId'] ?? 0,
      gameTitle: json['gameTitle'] ?? '',
      gameImage: json['gameImage'] ?? '',
      personalNote: json['personalNote'] ?? '',
      createdAt: DateTime.tryParse(json['createdAt'] ?? '') ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'gameId': gameId,
      'gameTitle': gameTitle,
      'gameImage': gameImage,
      'personalNote': personalNote,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}
