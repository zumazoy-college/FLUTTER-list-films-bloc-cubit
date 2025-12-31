class Movie {
  final int? id;
  final String title;
  final String director;
  final int year;
  final String genre;
  final String? description;
  final double? rating;
  final String? imagePath;
  final int position;

  Movie({
    this.id,
    required this.title,
    required this.director,
    required this.year,
    required this.genre,
    this.description,
    this.rating,
    this.imagePath,
    required this.position,
  });

  String get displayRating => '${rating?.toStringAsFixed(1) ?? "0"}/10';

  Map<String, dynamic> toMap() => {
    'id': id,
    'title': title,
    'director': director,
    'year': year,
    'genre': genre,
    'description': description,
    'rating': rating,
    'imagePath': imagePath,
    'position': position,
  };

  factory Movie.fromMap(Map<String, dynamic> map) => Movie(
    id: map['id'],
    title: map['title'],
    director: map['director'],
    year: map['year'],
    genre: map['genre'],
    description: map['description'],
    rating: map['rating'],
    imagePath: map['imagePath'],
    position: map['position'] ?? 0,
  );

  Movie copyWith({
    int? id,
    String? title,
    String? director,
    int? year,
    String? genre,
    String? description,
    double? rating,
    String? imagePath,
    int? position,
  }) => Movie(
    id: id ?? this.id,
    title: title ?? this.title,
    director: director ?? this.director,
    year: year ?? this.year,
    genre: genre ?? this.genre,
    description: description ?? this.description,
    rating: rating ?? this.rating,
    imagePath: imagePath ?? this.imagePath,
    position: position ?? this.position,
  );
}
