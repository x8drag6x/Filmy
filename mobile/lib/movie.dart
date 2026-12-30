class Movie {
  final int id;
  final String name;
  final String? discription;
  final String contentType;
  final int year;
  final String imageUrl;
  final bool watched;

  Movie({
    required this.id,
    required this.name,
    required this.discription,
    required this.contentType,
    required this.year,
    required this.imageUrl,
    required this.watched,
  });

  factory Movie.fromJson(Map<String, dynamic> json) {
    return Movie(
      id: json['id'],
      name: json['name'],
      discription: json['discription'],
      contentType: json['content_type'],
      year: json['year'],
      imageUrl: json['image_url'],
      watched: json['watched'],
    );
  }
}
