import 'package:material_ui/material_ui.dart';

import '../widgets/favorite_item_tile.dart';

class FavoriteScreen extends StatelessWidget {
  const FavoriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Favorite List'), centerTitle: true),
      body: ListView.builder(
        itemCount: 20, // Generates Item #0 through Item #19
        itemBuilder: (context, index) {
          return FavoriteItemTile(index: index);
        },
      ),
    );
  }
}
