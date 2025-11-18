part of 'character_list_bloc.dart';

enum CharacterListStatus { initial, loading, success, failure }

class CharacterListState extends Equatable {
  const CharacterListState({
    required this.status,
    required this.characters,
    required this.hasReachedMax,
    this.errorMessage,
  });

  const CharacterListState.initial()
      : this(
          status: CharacterListStatus.initial,
          characters: const [],
          hasReachedMax: false,
        );

  final CharacterListStatus status;
  final List<Character> characters;
  final bool hasReachedMax;
  final String? errorMessage;

  CharacterListState copyWith({
    CharacterListStatus? status,
    List<Character>? characters,
    bool? hasReachedMax,
    String? errorMessage,
  }) {
    return CharacterListState(
      status: status ?? this.status,
      characters: characters ?? this.characters,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [
        status,
        characters,
        hasReachedMax,
        errorMessage,
      ];
}


