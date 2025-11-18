import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

import '../../../domain/entities/character.dart';
import '../../../domain/usecases/get_characters_page_usecase.dart';

part 'character_list_event.dart';
part 'character_list_state.dart';

class CharacterListBloc
    extends Bloc<CharacterListEvent, CharacterListState> {
  CharacterListBloc(this._getCharactersPageUseCase)
      : super(const CharacterListState.initial()) {
    on<CharacterListStarted>(_onStarted);
    on<CharacterListLoadMore>(_onLoadMore);
    on<CharacterListRefreshed>(_onRefreshed);
  }

  final GetCharactersPageUseCase _getCharactersPageUseCase;
  int _page = 1;
  bool _isFetching = false;

  Future<void> _onStarted(
    CharacterListStarted event,
    Emitter<CharacterListState> emit,
  ) async {
    await _fetch(emit, reset: true);
  }

  Future<void> _onLoadMore(
    CharacterListLoadMore event,
    Emitter<CharacterListState> emit,
  ) async {
    if (state.hasReachedMax || _isFetching) return;
    await _fetch(emit);
  }

  Future<void> _onRefreshed(
    CharacterListRefreshed event,
    Emitter<CharacterListState> emit,
  ) async {
    await _fetch(emit, reset: true, forceRefresh: true);
  }

  Future<void> _fetch(
    Emitter<CharacterListState> emit, {
    bool reset = false,
    bool forceRefresh = false,
  }) async {
    if (_isFetching) return;
    _isFetching = true;
    if (reset) {
      _page = 1;
      emit(state.copyWith(
        status: CharacterListStatus.loading,
        characters: reset ? [] : state.characters,
        hasReachedMax: false,
      ));
    }
    try {
      final response = await _getCharactersPageUseCase(
        GetCharactersPageParams(
          page: _page,
          forceRefresh: forceRefresh,
        ),
      );
      final characters = [
        if (!reset) ...state.characters,
        ...response.characters,
      ];
      emit(
        state.copyWith(
          status: CharacterListStatus.success,
          characters: characters,
          hasReachedMax: !response.hasMore,
        ),
      );
      if (response.hasMore) {
        _page = response.page + 1;
      }
    } catch (error) {
      emit(
        state.copyWith(
          status: CharacterListStatus.failure,
          errorMessage: error.toString(),
        ),
      );
    } finally {
      _isFetching = false;
    }
  }
}


