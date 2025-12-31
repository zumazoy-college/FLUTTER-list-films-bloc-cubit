part of 'movies_cubit.dart';

class MoviesState {
  final List<Movie> movies;
  final bool isLoading;
  final String? error;

  const MoviesState({
    this.movies = const [],
    this.isLoading = false,
    this.error,
  });

  MoviesState copyWith({List<Movie>? movies, bool? isLoading, String? error}) {
    return MoviesState(
      movies: movies ?? this.movies,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
    );
  }
}
