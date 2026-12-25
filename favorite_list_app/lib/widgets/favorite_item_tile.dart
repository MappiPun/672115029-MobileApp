import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../providers/favorite_model.dart';

class FavoriteItemTile extends StatelessWidget {
  final int index;

  const FavoriteItemTile({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    return Consumer<FavoriteModel>(
      builder: (context, favoriteModel, child) {
        final isFav = favoriteModel.isFavorite(index);

        return ListTile(
          title: Text('Item #$index'),
          trailing: IconButton(
            icon: Icon(
              isFav ? Icons.favorite : Icons.favorite_border,
              color: isFav ? Colors.red : null,
            ),
            onPressed: () {
              // Show a quick message if the user tries to add a 6th favorite
              if (!isFav && favoriteModel.favoriteIndices.length >= 5) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Maximum limit of 5 favorite items reached!'),
                    duration: Duration(seconds: 1),
                  ),
                );
              }
              favoriteModel.toggleFavorite(index);
            },
          ),
        );
      },
    );
  }
}
