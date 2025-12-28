import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:hive_project/home_view.dart';
import 'package:path_provider/path_provider.dart';

late Box myBox;
late BoxCollection collection;

Future<Box> openHiveBox(String boxName) async {
  await Hive.initFlutter();
  return await Hive.openBox(boxName);
}

Future<BoxCollection> openHiveCollectionBox(Set<String> boxes) async {
  return await BoxCollection.open(
    'wael2', // Name of your database
    boxes, // Names of your boxes
    path: (await getDownloadsDirectory())!
        .path, // Path where to store your boxes (Only used in Flutter / Dart IO)
  );
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  myBox = await openHiveBox('mybox');
  // collection = await openHiveCollectionBox({'users', 'admin'});

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const HomeView(),
    );
  }
}
