part of 'character_detail_bloc.dart';

abstract class CharacterDetailEvent extends Equatable {
  const CharacterDetailEvent();

  @override
  List<Object?> get props => [];
}

class CharacterDetailRequested extends CharacterDetailEvent {
  const CharacterDetailRequested({
    required this.id,
    this.initialCharacter,
  });

  final int id;
  final Character? initialCharacter;

  @override
  List<Object?> get props => [id, initialCharacter];
}


