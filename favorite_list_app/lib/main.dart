import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'providers/favorite_model.dart';
import 'screens/favorite_screen.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => FavoriteModel(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Favorite List',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.pink),
        useMaterial3: true,
      ),
      home: const FavoriteScreen(),
    );
  }
}
