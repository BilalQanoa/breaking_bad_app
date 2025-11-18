part of 'character_detail_bloc.dart';

enum CharacterDetailStatus { initial, loading, success, failure }

class CharacterDetailState extends Equatable {
  const CharacterDetailState({
    required this.status,
    this.character,
    this.errorMessage,
  });

  const CharacterDetailState.initial()
      : this(status: CharacterDetailStatus.initial);

  final CharacterDetailStatus status;
  final Character? character;
  final String? errorMessage;

  CharacterDetailState copyWith({
    CharacterDetailStatus? status,
    Character? character,
    String? errorMessage,
  }) {
    return CharacterDetailState(
      status: status ?? this.status,
      character: character ?? this.character,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, character, errorMessage];
}


