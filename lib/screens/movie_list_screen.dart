import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:list_films_v2/cubit/movies_cubit.dart';
import 'package:list_films_v2/models/movie_model.dart';
import 'package:list_films_v2/screens/movie_edit_screen.dart';
import 'package:list_films_v2/screens/settings_screen.dart';
import 'package:list_films_v2/screens/movie_detail_screen.dart';
import 'package:list_films_v2/widgets/movie_card.dart';

class MovieListScreen extends StatelessWidget {
  const MovieListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Список фильмов'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed:
                () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const SettingsScreen(),
                  ),
                ),
          ),
        ],
      ),
      body: const _MovieListView(),
      floatingActionButton: const _AddMovieButton(),
    );
  }
}

class _MovieListView extends StatelessWidget {
  const _MovieListView();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MoviesCubit, MoviesState>(
      builder: (context, state) {
        if (state.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state.error != null) {
          return Center(child: Text(state.error!));
        }

        if (state.movies.isEmpty) {
          return const Center(child: Text('Список фильмов пуст'));
        }

        return ReorderableListView.builder(
          itemCount: state.movies.length,
          itemBuilder: (context, index) {
            final movie = state.movies[index];
            return MovieCard(
              key: ValueKey(movie.id),
              movie: movie,
              onEdit: () => _editMovie(context, movie),
              onDelete: () => _deleteMovie(context, movie.id!),
              onTap: () => _showMovieDetails(context, movie),
            );
          },
          onReorder: (oldIndex, newIndex) {
            context.read<MoviesCubit>().reorderMovies(oldIndex, newIndex);
          },
        );
      },
    );
  }

  void _editMovie(BuildContext context, Movie movie) {
    Navigator.push<Movie>(
      context,
      MaterialPageRoute(builder: (context) => MovieEditScreen(movie: movie)),
    ).then((result) {
      if (result != null) {
        context.read<MoviesCubit>().updateMovie(result);
      }
    });
  }

  void _deleteMovie(BuildContext context, int id) {
    context.read<MoviesCubit>().deleteMovie(id);
  }

  void _showMovieDetails(BuildContext context, Movie movie) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => MovieDetailScreen(movie: movie)),
    );
  }
}

class _AddMovieButton extends StatelessWidget {
  const _AddMovieButton();

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      child: const Icon(Icons.add),
      onPressed: () {
        Navigator.push<Movie>(
          context,
          MaterialPageRoute(builder: (context) => const MovieEditScreen()),
        ).then((result) {
          if (result != null) {
            context.read<MoviesCubit>().addMovie(result);
          }
        });
      },
    );
  }
}
