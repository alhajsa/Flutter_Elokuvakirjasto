// This screen shows details of one movie

import 'package:flutter/material.dart';
import '../models/movie.dart';
import 'add_edit_movie_screen.dart';

class MovieDetailsScreen extends StatelessWidget {
  final Movie movie;

  const MovieDetailsScreen({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(movie.title),
        backgroundColor: Colors.blueGrey,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => AddEditMovieScreen(movie: movie),
                ),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (movie.coverImageUrl != null && movie.coverImageUrl!.isNotEmpty)
              Center(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(
                    movie.coverImageUrl!,
                    height: 200,
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, _) => const Icon(Icons.movie, size: 80,),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                movie.title,
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              _infoRow('Ohjaaja(t)', movie.directorsList.join(', ')),
              _infoRow('Genre(t)', movie.genresList.join(', ')),
              _infoRow('Pääosa(t)', movie.mainActorsList.join(', ')),
              _infoRow('Kesto', movie.duration != null ? '${movie.duration} min' : ''),
              _infoRow('Julkaisuvuosi', movie.releaseYear?.toString() ?? ''),
              _infoRow('Formaatti', movie.formatsList.join(', ')),
              _infoRow('Kieli', movie.language ?? ''),
              _infoRow('Tekstitykset', movie.subtitlesList.join(', ')),
              _infoRow('Kokoelma', movie.collection ?? ''),
          ],
        ),
      ),
    );
  }

  // Helper widget for infoRow
  Widget _infoRow(String label, String value) {
    if(value.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text('$label:',
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.blueGrey,
            ),
          ),
         ),
         Expanded(child: Text(value)),
        ],
      ),
    );
  }
}