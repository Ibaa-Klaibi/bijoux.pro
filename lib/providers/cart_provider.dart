import 'package:flutter/material.dart';

class CartProvider extends ChangeNotifier {
  final List<Map<String, dynamic>> _cartList = [];
  final Map<String, double> _scaleMap = {};

  late List<bool> _selectedItems;
  late List<int> _quantities;
  double _totalPrice = 0.0;

  List<Map<String, dynamic>> get cartList => _cartList;
  List<bool> get selectedItems => _selectedItems;
  List<int> get quantities => _quantities;
  double get totalPrice => _totalPrice;

  double getScale(String productName) {
    return _scaleMap[productName] ?? 1.0;
  }

  void animateCartIcon(String productName) {
    _scaleMap[productName] = 1.5;
    notifyListeners();
    Future.delayed(const Duration(milliseconds: 150), () {
      _scaleMap[productName] = 1.0;
      notifyListeners();
    });
  }

  CartProvider() {
    _initializeCartState();
  }

  void _initializeCartState() {
    _selectedItems = List<bool>.filled(_cartList.length, false);
    _quantities = List<int>.filled(_cartList.length, 1);
    _calculateTotal();
  }

 void addToCart(Map<String, dynamic> product) {
  final existingItem = _cartList.firstWhere(
    (item) => item['name'] == product['name'],
    orElse: () => {},
  );

  if (existingItem.isNotEmpty) {
    final index = _cartList.indexOf(existingItem);
    _quantities[index]++;
  } else {
    _cartList.add(product);
    _selectedItems = List<bool>.filled(_cartList.length, false); 
    _quantities = List<int>.filled(_cartList.length, 1);        
  }
  _calculateTotal();
  notifyListeners();
}

  void updateQuantity(int index, int newQuantity) {
    if (index < _quantities.length) {
      _quantities[index] = newQuantity;
      _calculateTotal();
      notifyListeners();
    }
  }

  void removeItem(int index) {
    if (index < _cartList.length) {
      _cartList.removeAt(index);
      _selectedItems.removeAt(index);
      _quantities.removeAt(index);
      _calculateTotal();
      notifyListeners();
    }
  }

  void toggleItemSelected(int index, bool? value) {
    if (index < _selectedItems.length) {
      _selectedItems[index] = value ?? false;
      _calculateTotal();
      notifyListeners();
    }
  }

  void _calculateTotal() {
    double sum = 0.0;
    for (int i = 0; i < _cartList.length; i++) {
      if (_selectedItems[i]) {
        String priceString = _cartList[i]['price']!;
        double price = double.tryParse(priceString.replaceAll(RegExp(r'[^0-9.]'), '')) ?? 0.0;
        sum += price * _quantities[i];
      }
    }
    _totalPrice = sum;
    notifyListeners();
  }
}
