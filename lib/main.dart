import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'src/app.dart';
import 'src/core/constants/storage_keys.dart';
import 'src/core/di/service_locator.dart';
import 'src/data/models/character_model.dart';
import 'src/data/models/location_model.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(CharacterLocationModelAdapter());
  Hive.registerAdapter(CharacterModelAdapter());
  await Hive.openBox<CharacterModel>(StorageKeys.favorites);
  await Hive.openBox(StorageKeys.settings);
  await setupServiceLocator();
  runApp(const RickAndMortyApp());
}

class RickAndMortyApp extends StatelessWidget {
  const RickAndMortyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      builder: (_, __) => const App(),
    );
  }


}
