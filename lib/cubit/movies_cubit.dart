import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:list_films_v2/database/database_helper.dart';
import 'package:list_films_v2/models/movie_model.dart';

part 'movies_state.dart';

class MoviesCubit extends Cubit<MoviesState> {
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;

  MoviesCubit() : super(const MoviesState()) {
    loadMovies();
  }

  Future<void> loadMovies() async {
    emit(state.copyWith(isLoading: true, error: null));
    try {
      final movies = await _dbHelper.getMovies();
      emit(state.copyWith(movies: movies, isLoading: false));
    } catch (e) {
      emit(
        state.copyWith(
          error: 'Ошибка загрузки фильмов: ${e.toString()}',
          isLoading: false,
        ),
      );
    }
  }

  Future<void> addMovie(Movie movie) async {
    try {
      await _dbHelper.createMovie(movie);
      await loadMovies();
    } catch (e) {
      emit(state.copyWith(error: 'Ошибка добавления фильма: ${e.toString()}'));
    }
  }

  Future<void> updateMovie(Movie movie) async {
    try {
      await _dbHelper.updateMovie(movie);
      await loadMovies();
    } catch (e) {
      emit(state.copyWith(error: 'Ошибка обновления фильма: ${e.toString()}'));
    }
  }

  Future<void> deleteMovie(int id) async {
    try {
      await _dbHelper.deleteMovie(id);
      await loadMovies();
    } catch (e) {
      emit(state.copyWith(error: 'Ошибка удаления фильма: ${e.toString()}'));
    }
  }

  Future<void> reorderMovies(int oldIndex, int newIndex) async {
    try {
      final movies = List<Movie>.from(state.movies);
      int adjustedIndex = newIndex;
      if (oldIndex < newIndex) adjustedIndex -= 1;

      final movedItem = movies.removeAt(oldIndex);
      movies.insert(adjustedIndex, movedItem);

      await _dbHelper.reorderMovies(movies);
      await loadMovies();
    } catch (e) {
      emit(state.copyWith(error: 'Ошибка изменения порядка: ${e.toString()}'));
    }
  }
}
