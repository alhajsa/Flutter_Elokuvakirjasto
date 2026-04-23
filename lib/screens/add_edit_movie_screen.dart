// This page is for adding and editing a movie.

import 'package:flutter/material.dart';
import '../database/database_helper.dart';
import '../models/movie.dart';

class AddEditMovieScreen extends StatefulWidget {
  final Movie? movie; // if null movie is added, if not null movie is edited.

  const AddEditMovieScreen({super.key, this.movie});

  @override
  State<AddEditMovieScreen> createState() => _AddEditMovieScreenState();
}

class _AddEditMovieScreenState extends State<AddEditMovieScreen> {
  final _formKey = GlobalKey<FormState>(); // Key for validating the form.

  late final TextEditingController _titleController;
  late final TextEditingController _coverUrlController;
  late final TextEditingController _directorsController;
  late final TextEditingController _genresController;
  late final TextEditingController _actorsController;
  late final TextEditingController _durationController;
  late final TextEditingController _releaseYearController;
  late final TextEditingController _formatsController;
  late final TextEditingController _languageController;
  late final TextEditingController _subtitlesController;
  late final TextEditingController _collectionController;

  bool get _isEditing => widget.movie != null;

  @override
  void initState() {
    super.initState();
    final m = widget.movie; // existing movie or null

    _titleController = TextEditingController(text: m?.title ?? '');
    _coverUrlController = TextEditingController(text: m?.coverImageUrl ?? '');
    _directorsController = TextEditingController(text: m?.directors ?? '');
    _genresController = TextEditingController(text: m?.genres ?? '');
    _actorsController = TextEditingController(text: m?.mainActors ?? '');
    _durationController = TextEditingController(text: m?.duration?.toString() ?? '');
    _releaseYearController = TextEditingController(text: m?.releaseYear?.toString() ?? '');
    _formatsController = TextEditingController(text: m?.formats ?? '');
    _languageController = TextEditingController(text: m?.language ?? '');
    _subtitlesController = TextEditingController(text: m?.subtitles ?? '');
    _collectionController = TextEditingController(text: m?.collection ?? '');
  }

  @override
  void dispose() {
    _titleController.dispose();
    _coverUrlController.dispose();
    _directorsController.dispose();
    _genresController.dispose();
    _actorsController.dispose();
    _durationController.dispose();
    _releaseYearController.dispose();
    _formatsController.dispose();
    _languageController.dispose();
    _subtitlesController.dispose();
    _collectionController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    try {

    if (!_formKey.currentState!.validate()) return; // Check for validation.

    final movie = Movie(
      id: widget.movie?.id, // original id is saved on updating
      title: _titleController.text.trim(),
      coverImageUrl: _coverUrlController.text.trim().isEmpty
          ? null
          : _coverUrlController.text.trim(),
      directors: _directorsController.text.trim(),
      genres: _genresController.text.trim(),
      mainActors: _actorsController.text.trim(),
      duration: int.tryParse(_durationController.text.trim()),
      releaseYear: int.tryParse(_releaseYearController.text.trim()),
      formats: _formatsController.text.trim(),
      language: _languageController.text.trim().isEmpty
          ? null
          : _languageController.text.trim(),
      subtitles: _subtitlesController.text.trim(),
      collection: _collectionController.text.trim().isEmpty
          ? null
          : _collectionController.text.trim(),
    );

    //print('Movie-olio luotu: ${movie.title}');

    if (_isEditing) {
      await DatabaseHelper.instance.updateMovie(movie);
    } else {
      await DatabaseHelper.instance.insertMovie(movie);
    }

    // print('Tallennus onnistui, poistutaan sivulta...');

    if (mounted) Navigator.pop(context);
  }catch (e, stackTrace) {
    print('VIRHE _save()-metodissa: $e');
    print('Stack trace: $stackTrace');
  }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_isEditing ? 'Muokkaa elokuvaa' : 'Lisää elokuva'),
        backgroundColor: Colors.blueGrey,
        foregroundColor: Colors.white,
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              _buildField(_titleController, 'Elokuvan nimi *',
                  validator: (v) =>
                      v == null || v.trim().isEmpty ? 'Nimi on pakollinen' : null),
              _buildField(_coverUrlController, 'Kansikuvan URL (vapaaehtoinen)'),
              _buildField(_directorsController, 'Ohjaaja(t)',
                  hint: 'Useampi erota pilkulla, esim: Nolan, Spielberg'),
              _buildField(_genresController, 'Genre(t)',
                  hint: 'Useampi erota pilkulla, esim: Toiminta, Sci-Fi'),
              _buildField(_actorsController, 'Pääosan esittäjä(t)',
                  hint: 'Useampi erota pilkulla'),
              _buildField(_durationController, 'Kesto (minuutteina)',
                  keyboardType: TextInputType.number),
              _buildField(_releaseYearController, 'Julkaisuvuosi',
                  keyboardType: TextInputType.number),
              _buildField(_formatsController, 'Formaatti(t)',
                  hint: 'Useampi erota pilkulla'),
              _buildField(_languageController, 'Elokuvan kieli'),
              _buildField(_subtitlesController, 'Elokuvan tekstitykset',
                  hint: 'Esim: FI, EN, SV'),
              _buildField(_collectionController, 'Kokoelma (vapaaehtoinen)',
                  hint: 'Esim: Marvel Cinematic Universe'),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _save,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueGrey,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  child: Text(
                    _isEditing ? 'Tallenna muutokset' : 'Lisää kirjastoon',
                    style: const TextStyle(fontSize: 16),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Helper widget for building a text field
  Widget _buildField(
    TextEditingController controller,
    String label, {
    String? hint,
    TextInputType keyboardType = TextInputType.text,
    String? Function(String?)? validator,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        validator: validator,
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          border: const OutlineInputBorder(),
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        ),
      ),
    );
  }
}