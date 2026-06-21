class Article {
  final int id;
  final String title;
  final String url;
  final String imageUrl;
  final String newsSite;
  final String summary;

  Article({
    required this.id,
    required this.title,
    required this.url,
    required this.imageUrl,
    required this.newsSite,
    required this.summary,
  });

  factory Article.fromJson(Map<String, dynamic> json) {
    return Article(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      url: json['url'] ?? '',
      // Menyesuaikan dengan kunci 'image_url' dari API v4
      imageUrl: json['image_url'] ?? 'https://images.unsplash.com/photo-1451187580459-43490279c0fa?w=600',
      newsSite: json['news_site'] ?? 'Unknown Site',
      summary: json['summary'] ?? 'No description available.',
    );
  }
}