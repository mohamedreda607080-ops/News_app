class ArticleModel {
  final String title;
  final String? description;
  final String? image;
  final String? url;
  final String? author;

  ArticleModel({
    required this.title,
    this.description,
    this.image, this.url,
    this.author
  });

  factory ArticleModel.fromJson(Map<String, dynamic> json) {
    return ArticleModel(
      title: json['title'] ?? "",
      description: json['description'],
      image: json['urlToImage'],
      url: json['url'],
      author: json['author'],
    );
  }
}