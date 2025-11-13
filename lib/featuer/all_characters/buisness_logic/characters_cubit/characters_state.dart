part of 'characters_cubit.dart';

sealed class CharactersState extends Equatable {
  const CharactersState();
}

final class CharactersInitial extends CharactersState {
  @override
  List<Object> get props => [];
}
