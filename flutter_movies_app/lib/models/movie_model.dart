class Movie {
  final String title;
  final String year;
  final String imdbID;
  final String poster;
  final String? imdbRating;
  final String? plot;

  Movie({
    required this.title,
    required this.year,
    required this.imdbID,
    required this.poster,
    this.imdbRating,
    this.plot,
  });

  factory Movie.fromJson(Map<String, dynamic> json) {
    return Movie(
      title: json['Title'] ?? '',
      year: json['Year'] ?? '',
      imdbID: json['imdbID'] ?? '',
      poster: json['Poster'] ?? '',
      imdbRating: json['imdbRating'],
      plot: json['Plot'],
    );
  }
}