import 'package:material_ui/material_ui.dart';

class FavoriteModel extends ChangeNotifier {
  final List<int> _favoriteIndices = [];

  List<int> get favoriteIndices => _favoriteIndices;

  bool isFavorite(int index) {
    return _favoriteIndices.contains(index);
  }

  void toggleFavorite(int index) {
    if (_favoriteIndices.contains(index)) {
      _favoriteIndices.remove(index);
      notifyListeners();
    } else {
      // Enforce the 5-item limit
      if (_favoriteIndices.length < 5) {
        _favoriteIndices.add(index);
        notifyListeners();
      }
    }
  }
}
