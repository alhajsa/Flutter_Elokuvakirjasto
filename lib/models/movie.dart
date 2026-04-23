// This file tells Flutter, what information want to store about a movie, and how to store it.
// Made with the help of ClaudeAi.

class Movie {
  final int? id; // Null, because movie hasn't been created yet.
  final String title;
  final String? coverImageUrl; // Voluntary, because some movies might not have a cover image.
  final String directors;
  final String genres;
  final String mainActors;
  final int? duration;
  final int? releaseYear;
  final String formats;
  final String? language;
  final String subtitles;
  final String? collection; // Voluntary, because some movies might not be in a collection.

  Movie({   // Constructor, to create a new movie object with the given information.
    this.id,
    required this.title,
    this.coverImageUrl,
    required this.directors,
    required this.genres,
    required this.mainActors,
    this.duration,
    this.releaseYear,
    required this.formats,
    this.language,
    required this.subtitles,
    this.collection,
  });

  // Method to convert a movie object to a map, so it can be stored in the database.
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'coverImageUrl': coverImageUrl,
      'directors': directors,
      'genres': genres,
      'mainActors': mainActors,
      'duration': duration,
      'releaseYear': releaseYear,
      'formats': formats,
      'language': language,
      'subtitles': subtitles,
      'collection': collection,
    };
  }

  // Factory method to create a movie object from a map, when retrieving it from the database.
  factory Movie.fromMap(Map<String, dynamic> map) {
    return Movie(
      id: map['id'],
      title: map['title'] ?? '', // If title is null, use an empty string as a default value.
      coverImageUrl: map['coverImageUrl'],
      directors: map['directors'] ?? '', // If directors is null, use an empty string as a default value.
      genres: map['genres'] ?? '', // If genres is null, use an empty string as a default value.
      mainActors: map['mainActors'] ?? '', // If mainActors is null, use an empty string as a default value.
      duration: map['duration'] ?? 0, // If duration is null, use 0 as a default value.
      releaseYear: map['releaseYear'] ?? 0, // If releaseYear is null, use 0 as a default value.
      formats: map['formats'] ?? '', // If formats is null, use an empty string as a default value.
      language: map['language'], // If language is null, use an empty string as a default value.
      subtitles: map['subtitles'] ?? '', // If subtitles is null, use an empty string as a default value.
      collection: map['collection'], // If collection is null, use an empty string as a default value.
    );
  }

  // Helper getters to convert comma separated values to lists
  List<String> get directorsList => _splitField(directors);
  List<String> get genresList => _splitField(genres);
  List<String> get mainActorsList => _splitField(mainActors);
  List<String> get formatsList => _splitField(formats);
  List<String> get subtitlesList => _splitField(subtitles);

  List<String> _splitField(String value) =>     // Method to split values into lists instead comma separated values
    value.split(',').map((e) => e.trim()).where((e) => e.isNotEmpty).toList();

}