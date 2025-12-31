import 'dart:io';
import 'package:flutter/material.dart';
import 'package:list_films_v2/models/movie_model.dart';

class MovieDetailScreen extends StatelessWidget {
  final Movie movie;
  const MovieDetailScreen({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(movie.title)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildMoviePoster(),
            const SizedBox(height: 20),
            _buildMovieTitle(),
            const SizedBox(height: 16),
            _buildMovieDetails(),
            const SizedBox(height: 16),
            _buildMovieDescription(),
          ],
        ),
      ),
    );
  }

  Widget _buildMoviePoster() {
    return Center(
      child:
          movie.imagePath != null
              ? Image.file(
                File(movie.imagePath!),
                height: 300,
                fit: BoxFit.contain,
              )
              : const Icon(Icons.movie, size: 150),
    );
  }

  Widget _buildMovieTitle() {
    return Text(
      movie.title,
      style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
    );
  }

  Widget _buildMovieDetails() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildDetailRow(Icons.person, 'Режиссер', movie.director),
        _buildDetailRow(Icons.calendar_today, 'Год', movie.year.toString()),
        _buildDetailRow(Icons.category, 'Жанр', movie.genre),
        _buildDetailRow(
          Icons.star,
          'Рейтинг',
          movie.displayRating,
          iconColor: Colors.amber,
        ),
      ],
    );
  }

  Widget _buildDetailRow(
    IconData icon,
    String label,
    String value, {
    Color? iconColor,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: iconColor, size: 24),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 4),
                Text(value, style: const TextStyle(fontSize: 16)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMovieDescription() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Описание',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Text(
          movie.description ?? 'Описание отсутствует',
          style: const TextStyle(fontSize: 16),
        ),
      ],
    );
  }
}
