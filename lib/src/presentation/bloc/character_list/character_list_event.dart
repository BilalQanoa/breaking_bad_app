part of 'character_list_bloc.dart';

abstract class CharacterListEvent extends Equatable {
  const CharacterListEvent();

  @override
  List<Object?> get props => [];
}

class CharacterListStarted extends CharacterListEvent {
  const CharacterListStarted();
}

class CharacterListLoadMore extends CharacterListEvent {
  const CharacterListLoadMore();
}

class CharacterListRefreshed extends CharacterListEvent {
  const CharacterListRefreshed();
}


