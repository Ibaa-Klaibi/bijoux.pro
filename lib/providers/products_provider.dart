import 'package:flutter/material.dart';

class ProductsProvider extends ChangeNotifier {
  final List<String> categories = [
    'All',
    'Rings',
    'Necklaces',
    'Bracelets',
    'Earrings',
    'Sets',
  ];
  String _selectedCategory = "All";
  String _searchQuery = "";

  final List<Map<String, dynamic>> productsList = [
    {"name": "Elegant gold bracelet", "image": "images/bracelet1.jpg", "price": "50\$", "category": "Bracelets"},
    {"name": "Butterfly jewelry set", "image": "images/set (1).jpg", "price": "55\$", "category": "Sets"},
    {"name": "Silver Butterfly Ring", "image": "images/ring2.jpg", "price": "45\$", "category": "Rings"},
    {"name": "Gold and pearl necklace", "image": "images/Necklace (5).jpg", "price": "30\$", "category": "Necklaces"},
    {"name": "Golden butterfly bracelet", "image": "images/bracelet5.jpg", "price": "33\$", "category": "Bracelets"},
    {"name": "Golden butterfly earrings", "image": "images/Earrings (1).jpg", "price": "23\$", "category": "Earrings"},
    {"name": "Heartbeat Necklace", "image": "images/Necklace (6).jpg", "price": "70\$", "category": "Necklaces"},
    {"name": "Gold & Pearl Duo ring", "image": "images/ring1.jpg", "price": "50\$", "category": "Rings"},
    {"name": "Butterfly style earrings", "image": "images/Earrings (2).jpg", "price": "20\$", "category": "Earrings"},
    {"name": "Gold Butterfly Band with Stones", "image": "images/ring11.jpg", "price": "30\$", "category": "Rings"},
    {"name": "Golden rose bracelet", "image": "images/bracelet6.jpg", "price": "45\$", "category": "Bracelets"},
    {"name": "Butterfly jewelry combo", "image": "images/set (8).jpg", "price": "50\$", "category": "Sets"},
    {"name": "Golden heart earrings", "image": "images/Earrings (6).jpg", "price": "30\$", "category": "Earrings"},
    {"name": "Three studded gold rings", "image": "images/ring 12.jpg", "price": "72\$", "category": "Rings"},
    {"name": "Rose gold bracelet", "image": "images/bracelet4.jpg", "price": "65\$", "category": "Bracelets"},
    {"name": "Silver butterfly necklace", "image": "images/Necklace (1).jpg", "price": "20\$", "category": "Necklaces"},
    {"name": "Rose jewelry set2", "image": "images/set (3).jpg", "price": "40\$", "category": "Sets"},
    {"name": "Silver Heart & Zigzag Band", "image": "images/ring4.jpg", "price": "60\$", "category": "Rings"},
    {"name": "Butterfly charm bracelet", "image": "images/bracelet9.jpg", "price": "50\$", "category": "Bracelets"},
    {"name": "Pearl and gold necklace", "image": "images/Necklace (2).jpg", "price": "32\$", "category": "Necklaces"},
    {"name": "Golden butterfly studs", "image": "images/Earrings (3).jpg", "price": "20\$", "category": "Earrings"},
    {"name": "Butterfly ring", "image": "images/ring3.jpg", "price": "35\$", "category": "Rings"},
    {"name": "Gold infinity bracelet", "image": "images/bracelet10.jpg", "price": "23\$", "category": "Bracelets"},
    {"name": "Elegant gold necklace ", "image": "images/Necklace (4).jpg", "price": "18\$", "category": "Necklaces"},
    {"name": "Infinity Jewelry Collection", "image": "images/set (6).jpg", "price": "75\$", "category": "Sets"},
    {"name": "Gold Bow Ring with Gemstones", "image": "images/ring13.jpg", "price": "53\$", "category": "Rings"},
    {"name": "Elegant earrings set", "image": "images/Earrings (5).jpg", "price": "55\$", "category": "Earrings"},
    {"name": "Golden charm bracelet", "image": "images/bracelet3.jpg", "price": "40\$", "category": "Bracelets"},
    {"name": "Rose jewelry set", "image": "images/set (2).jpg", "price": "50\$", "category": "Sets"},
    {"name": "Golden heart necklace", "image": "images/Necklace (3).jpg", "price": "27\$", "category": "Necklaces"},
    {"name": "Butterfly jewelry pack", "image": "images/set (9).jpg", "price": "65\$", "category": "Sets"},
    {"name": "Silver Butterfly with Blue Gemstones", "image": "images/ring6.jpg", "price": "55\$", "category": "Rings"},
    {"name": "Butterfly style drops", "image": "images/Earrings (4).jpg", "price": "15\$", "category": "Earrings"},
    {"name": "Golden rose bangle", "image": "images/bracelet6.jpg", "price": "45\$", "category": "Bracelets"},
    {"name": "Pearl jewelry set", "image": "images/set (7).jpg", "price": "80\$", "category": "Sets"},
    {"name": "Butterfly style set", "image": "images/set (11).jpg", "price": "45\$", "category": "Sets"},
  ];

  String get selectedCategory => _selectedCategory;
  String get searchQuery => _searchQuery;

  List<Map<String, dynamic>> get products => productsList;

  void selectCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  List<Map<String, dynamic>> get filteredProducts {
    final List<Map<String, dynamic>> filteredList = _selectedCategory == 'All'
        ? productsList
        : productsList.where((product) => product['category'] == _selectedCategory).toList();

    if (_searchQuery.isNotEmpty) {
      return filteredList.where((product) {
        return product['name'].toLowerCase().contains(_searchQuery.toLowerCase());
      }).toList();
    }
    return filteredList;
  }
}