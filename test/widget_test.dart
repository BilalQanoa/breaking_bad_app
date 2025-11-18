// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';

import 'package:flutter_breaking/main.dart';
import 'package:flutter_breaking/src/core/constants/storage_keys.dart';
import 'package:flutter_breaking/src/core/di/service_locator.dart';
import 'package:flutter_breaking/src/data/models/character_model.dart';
import 'package:flutter_breaking/src/data/models/location_model.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    final tempDir = await Directory.systemTemp.createTemp('hive_test');
    Hive.init(tempDir.path);
    Hive.registerAdapter(CharacterLocationModelAdapter());
    Hive.registerAdapter(CharacterModelAdapter());
    await Hive.openBox<CharacterModel>(StorageKeys.favorites);
    await Hive.openBox(StorageKeys.settings);
    await sl.reset();
    await setupServiceLocator();
  });

  tearDownAll(() async {
    await sl.reset();
    await Hive.deleteFromDisk();
  });

  testWidgets('App renders material shell', (WidgetTester tester) async {
    await tester.pumpWidget(const RickAndMortyApp());
    await tester.pumpAndSettle();

    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
