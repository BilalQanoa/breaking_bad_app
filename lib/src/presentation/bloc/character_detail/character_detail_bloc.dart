import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

import '../../../domain/entities/character.dart';
import '../../../domain/usecases/get_character_detail_usecase.dart';

part 'character_detail_event.dart';
part 'character_detail_state.dart';

class CharacterDetailBloc
    extends Bloc<CharacterDetailEvent, CharacterDetailState> {
  CharacterDetailBloc(this._getCharacterDetailUseCase)
      : super(const CharacterDetailState.initial()) {
    on<CharacterDetailRequested>(_onCharacterRequested);
  }

  final GetCharacterDetailUseCase _getCharacterDetailUseCase;

  Future<void> _onCharacterRequested(
    CharacterDetailRequested event,
    Emitter<CharacterDetailState> emit,
  ) async {
    emit(
      state.copyWith(
        status: CharacterDetailStatus.loading,
        character: event.initialCharacter ?? state.character,
      ),
    );
    try {
      final character = await _getCharacterDetailUseCase(
        GetCharacterDetailParams(event.id),
      );
      emit(
        state.copyWith(
          status: CharacterDetailStatus.success,
          character: character,
        ),
      );
    } catch (error) {
      emit(
        state.copyWith(
          status: CharacterDetailStatus.failure,
          errorMessage: error.toString(),
        ),
      );
    }
  }
}


