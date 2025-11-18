import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

import '../../../domain/entities/character.dart';
import '../../../domain/usecases/remove_favorite_usecase.dart';
import '../../../domain/usecases/toggle_favorite_usecase.dart';
import '../../../domain/usecases/usecase.dart';
import '../../../domain/usecases/watch_favorites_usecase.dart';

part 'favorites_event.dart';
part 'favorites_state.dart';

class FavoritesBloc extends Bloc<FavoritesEvent, FavoritesState> {
  FavoritesBloc({
    required WatchFavoritesUseCase watchFavoritesUseCase,
    required ToggleFavoriteUseCase toggleFavoriteUseCase,
    required RemoveFavoriteUseCase removeFavoriteUseCase,
  })  : _watchFavoritesUseCase = watchFavoritesUseCase,
        _toggleFavoriteUseCase = toggleFavoriteUseCase,
        _removeFavoriteUseCase = removeFavoriteUseCase,
        super(const FavoritesState.initial()) {
    on<FavoritesSubscriptionRequested>(_onSubscriptionRequested);
    on<_FavoritesUpdated>(_onFavoritesUpdated);
    on<FavoriteToggled>(_onFavoriteToggled);
    on<FavoriteRemoved>(_onFavoriteRemoved);
  }

  final WatchFavoritesUseCase _watchFavoritesUseCase;
  final ToggleFavoriteUseCase _toggleFavoriteUseCase;
  final RemoveFavoriteUseCase _removeFavoriteUseCase;
  StreamSubscription<List<Character>>? _favoritesSubscription;

  Future<void> _onSubscriptionRequested(
    FavoritesSubscriptionRequested event,
    Emitter<FavoritesState> emit,
  ) async {
    emit(state.copyWith(status: FavoritesStatus.loading));
    await _favoritesSubscription?.cancel();
    _favoritesSubscription = _watchFavoritesUseCase(const NoParams()).listen(
          (favorites) => add(_FavoritesUpdated(favorites)),
        );
  }

  void _onFavoritesUpdated(
    _FavoritesUpdated event,
    Emitter<FavoritesState> emit,
  ) {
    emit(
      state.copyWith(
        status: FavoritesStatus.success,
        favorites: event.favorites,
      ),
    );
  }

  Future<void> _onFavoriteToggled(
    FavoriteToggled event,
    Emitter<FavoritesState> emit,
  ) async {
    try {
      await _toggleFavoriteUseCase(ToggleFavoriteParams(event.character));
    } catch (error) {
      emit(
        state.copyWith(
          status: FavoritesStatus.failure,
          errorMessage: error.toString(),
        ),
      );
    }
  }

  Future<void> _onFavoriteRemoved(
    FavoriteRemoved event,
    Emitter<FavoritesState> emit,
  ) async {
    try {
      await _removeFavoriteUseCase(RemoveFavoriteParams(event.characterId));
    } catch (error) {
      emit(
        state.copyWith(
          status: FavoritesStatus.failure,
          errorMessage: error.toString(),
        ),
      );
    }
  }

  @override
  Future<void> close() async {
    await _favoritesSubscription?.cancel();
    await super.close();
  }
}


