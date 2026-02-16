

import '../model/all_product_model.dart';
import '../model/favorite_item.dart';


class FavoriteController {
  static final FavoriteController instance = FavoriteController._internal();
  FavoriteController._internal();

  final List<FavoriteItem> favoriteItems = [];

  void toggleFavorite(Product product) {
    final index = favoriteItems.indexWhere((item) => item.product.id == product.id);
    if (index != -1) {
      favoriteItems.removeAt(index); // remove if already favorite
    } else {
      favoriteItems.add(FavoriteItem(product: product));
    }
  }

  bool isFavorite(Product product) {
    return favoriteItems.any((item) => item.product.id == product.id);
  }

  void removeFavorite(Product product) {
    favoriteItems.removeWhere((item) => item.product.id == product.id);
  }
}
