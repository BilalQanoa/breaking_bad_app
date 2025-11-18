part of 'favorites_bloc.dart';

enum FavoritesStatus { initial, loading, success, failure }

class FavoritesState extends Equatable {
  const FavoritesState({
    required this.status,
    required this.favorites,
    this.errorMessage,
  });

  const FavoritesState.initial()
      : this(
          status: FavoritesStatus.initial,
          favorites: const [],
        );

  final FavoritesStatus status;
  final List<Character> favorites;
  final String? errorMessage;

  FavoritesState copyWith({
    FavoritesStatus? status,
    List<Character>? favorites,
    String? errorMessage,
  }) {
    return FavoritesState(
      status: status ?? this.status,
      favorites: favorites ?? this.favorites,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  bool isFavorite(int id) =>
      favorites.any((character) => character.id == id);

  @override
  List<Object?> get props => [status, favorites, errorMessage];
}


