import 'package:flutter/material.dart';

class FavoritesProvider extends ChangeNotifier {
  final List<Map<String, dynamic>> _favoriteList = [];
  
  List<Map<String, dynamic>> get favoriteList => _favoriteList;

  bool isFavorite(Map<String, dynamic> product) {
  return _favoriteList.any((item) => item['name'] == product['name']);
}

  void addToFavorites(Map<String, dynamic> product) {
    if (!isFavorite(product)) {
      _favoriteList.add(product);
      notifyListeners();
    }
  }

  void removeFromFavorites(Map<String, dynamic> product) {
  _favoriteList.removeWhere((item) => item['name'] == product['name']);
  notifyListeners();
}

}