import 'dart:async';

import 'package:hive/hive.dart';

import '../../models/character_model.dart';

class FavoritesLocalDataSource {
  FavoritesLocalDataSource(this._favoritesBox);

  final Box<CharacterModel> _favoritesBox;

  Future<void> saveFavorite(CharacterModel model) async {
    await _favoritesBox.put(model.characterId, model);
  }

  Future<void> removeFavorite(int id) async {
    await _favoritesBox.delete(id);
  }

  Future<bool> isFavorite(int id) async {
    return _favoritesBox.containsKey(id);
  }

  List<CharacterModel> getFavorites() =>
      _favoritesBox.values.toList(growable: false);

  Stream<List<CharacterModel>> watchFavorites() {
    final controller = StreamController<List<CharacterModel>>.broadcast();
    controller.add(getFavorites());
    final subscription = _favoritesBox.watch().listen((_) {
      controller.add(getFavorites());
    });
    controller.onCancel = subscription.cancel;
    return controller.stream;
  }
}


