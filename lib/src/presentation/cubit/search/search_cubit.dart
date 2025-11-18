import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

import '../../../core/utils/debouncer.dart';
import '../../../domain/entities/character.dart';
import '../../../domain/usecases/search_characters_usecase.dart';

part 'search_state.dart';

class SearchCubit extends Cubit<SearchState> {
  SearchCubit(
    this._searchCharactersUseCase, {
    Debouncer? debouncer,
  })  : _debouncer = debouncer ?? Debouncer(),
        super(const SearchState());

  final SearchCharactersUseCase _searchCharactersUseCase;
  final Debouncer _debouncer;

  void queryChanged(String query) {
    final normalized = query.trim();
    if (normalized.isEmpty) {
      emit(const SearchState());
      return;
    }
    emit(
      state.copyWith(
        query: normalized,
        status: SearchStatus.loading,
        errorMessage: null,
      ),
    );
    final currentQuery = normalized;
    _debouncer.run(() async {
      try {
        final results = await _searchCharactersUseCase(
          SearchCharactersParams(currentQuery),
        );
        if (state.query != currentQuery) return;
        emit(
          state.copyWith(
            query: currentQuery,
            results: results,
            status: SearchStatus.success,
            errorMessage: null,
          ),
        );
      } catch (error) {
        if (state.query != currentQuery) return;
        emit(
          state.copyWith(
            status: SearchStatus.failure,
            errorMessage: error.toString(),
          ),
        );
      }
    });
  }

  void clear() => emit(const SearchState());

  @override
  Future<void> close() {
    _debouncer.dispose();
    return super.close();
  }
}

