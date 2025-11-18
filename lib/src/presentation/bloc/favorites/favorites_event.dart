part of 'favorites_bloc.dart';

abstract class FavoritesEvent extends Equatable {
  const FavoritesEvent();

  @override
  List<Object?> get props => [];
}

class FavoritesSubscriptionRequested extends FavoritesEvent {
  const FavoritesSubscriptionRequested();
}

class FavoriteToggled extends FavoritesEvent {
  const FavoriteToggled(this.character);

  final Character character;

  @override
  List<Object?> get props => [character];
}

class FavoriteRemoved extends FavoritesEvent {
  const FavoriteRemoved(this.characterId);

  final int characterId;

  @override
  List<Object?> get props => [characterId];
}

class _FavoritesUpdated extends FavoritesEvent {
  const _FavoritesUpdated(this.favorites);

  final List<Character> favorites;

  @override
  List<Object?> get props => [favorites];
}


