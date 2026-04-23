// This is the main program

import 'package:flutter/material.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'screens/movie_list_screen.dart';

void main() {
  sqfliteFfiInit();
  runApp(const ElokuvakirjastoApp());
}

class ElokuvakirjastoApp extends StatelessWidget {
  const ElokuvakirjastoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Elokuvakirjasto',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueGrey),
        useMaterial3: true,
      ),
      home: const MovieListScreen(),
    );
  }
}