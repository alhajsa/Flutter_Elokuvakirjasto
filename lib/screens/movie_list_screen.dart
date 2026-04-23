// This screen shows a list of movies in the database.

import 'package:flutter/material.dart';
import '../database/database_helper.dart';
import '../models/movie.dart';
import 'movie_details_screen.dart';
import 'add_edit_movie_screen.dart';

class MovieListScreen extends StatefulWidget{
  const MovieListScreen({super.key});

  @override
  State<MovieListScreen> createState() => _MovieListScreenState(); // Creates initial state for the screen.
}

class _MovieListScreenState extends State<MovieListScreen> {
  List<Movie> _movies = []; // List of all movies.

  @override
  void initState() {
    super.initState();
    _loadMovies(); // Loads movies at screen start.
  }

  // Gets movies from databse and updates state.
  Future<void> _loadMovies() async {
    final movies = await DatabaseHelper.instance.getMovies();
    setState(() {
      _movies = movies; // Tells Flutter what needs to be redrawn on screen.
    });
  }

  // Deletes movie and updates list
  Future<void> _deleteMovie(int id) async {
    await DatabaseHelper.instance.deleteMovie(id);
    _loadMovies();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Elokuvakirjasto'),
        backgroundColor: Colors.blueGrey,
        foregroundColor: Colors.white,
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () async {
            await Navigator.push(
              context,
              MaterialPageRoute(builder:  (_) => const AddEditMovieScreen()),
            );
            _loadMovies();
          },
          backgroundColor: Colors.blueGrey,
          child: const Icon(Icons.add, color: Colors.white),
        ),
        body: _movies.isEmpty
            ? const Center(
              child: Text(
                'Kirjasto on tyhjä.\nLisää ensimmäinen elokuva.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: Colors.black),
                ),
              )
            : ListView.builder(
              itemCount: _movies.length,
              itemBuilder: (context, index) {
                final movie = _movies[index];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  child: ListTile(
                    leading: movie.coverImageUrl != null && movie.coverImageUrl!.isNotEmpty
                        ? ClipRRect(
                          borderRadius: BorderRadiusGeometry.circular(4),
                          child: Image.network(
                            movie.coverImageUrl!,
                            width: 40,
                            height: 60,
                            fit: BoxFit.cover,
                            errorBuilder: (_, _, _) => 
                              const Icon(Icons.movie, size: 40),
                              ),
                            )
                          : const Icon(Icons.movie, size: 40, color: Colors.deepPurple),
                          title: Text(
                            movie.title,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                            ),
                          subtitle: Text(
                            movie.releaseYear != null ? '${movie.releaseYear}' : '',
                          ),
                          onTap: () async {
                            await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => MovieDetailsScreen(movie: movie), 
                              ),
                            );
                            _loadMovies();
                          },
                          trailing: IconButton(
                            icon: const Icon(Icons.delete_outline, color: Colors.red),
                            onPressed: () => _confirmDelete(context, movie),
                            ),
                          ),
                        );                
              },
            ),
          );
  }

  // Confirms delete function.
  void _confirmDelete(BuildContext context, Movie movie) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Poistetaanko elokuva?'),
        content: Text('Haluatko varmasti poistaa elokuvan "${movie.title}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Peruuta'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _deleteMovie(movie.id!);
            }, 
            child: const Text('Poista', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
     );
  }
}