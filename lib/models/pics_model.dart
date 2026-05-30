class PicsModel {
  final String id;
  final String author;
  final String downloadUrl;

  PicsModel({
    required this.id,
    required this.author,
    required this.downloadUrl,
  });

  factory PicsModel.fromJson(Map<String, dynamic> json) {
    return PicsModel(
      id: json['id'].toString(),
      author: json['author'] ?? '',
      downloadUrl: json['download_url'] ?? '',
    );
  }
}