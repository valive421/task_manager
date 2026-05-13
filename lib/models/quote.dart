class Quote {
  final String content;
  final String author;

  Quote({
    required this.content,
    required this.author,
  });

  /// Create Quote from JSON response
  factory Quote.fromJson(Map<String, dynamic> json) {
    return Quote(
      content: json['content'] ?? json['quote'] ?? 'No content available',
      author: json['author'] ?? 'Unknown',
    );
  }

  /// Convert Quote to JSON
  Map<String, dynamic> toJson() {
    return {
      'content': content,
      'author': author,
    };
  }

  @override
  String toString() => 'Quote(content: $content, author: $author)';
}
