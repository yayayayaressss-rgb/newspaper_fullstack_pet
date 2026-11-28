class UnparsedArticle {
  final String title;
  final String content;
  final String url;
  final String imageUrl;
  final bool isNewArticle;

  const UnparsedArticle({
    required this.title,
    required this.content,
    required this.url,
    required this.imageUrl,
    required this.isNewArticle,
  });
}
