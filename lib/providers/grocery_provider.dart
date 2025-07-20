import 'package:flutter/material.dart';
import '../models/product.dart';

class GroceryProvider with ChangeNotifier {
  List<Product> _products = [
    Product(id: '1', name: 'Apples', price: 50, imageUrl: 'https://via.placeholder.com/150'),
    Product(id: '2', name: 'Bananas', price: 30, imageUrl: 'https://via.placeholder.com/150'),
    Product(id: '3', name: 'Milk', price: 60, imageUrl: 'https://via.placeholder.com/150'),
    Product(id: '4', name: 'Bread', price: 40, imageUrl: 'https://via.placeholder.com/150'),
  ];

  List<Product> get products => _products;

  List<Product> _wishlist = [];
  List<Product> _cart = [];

  List<Product> get wishlist => _wishlist;
  List<Product> get cart => _cart;

  void addToWishlist(Product product) {
    if (!_wishlist.contains(product)) {
      _wishlist.add(product);
      notifyListeners();
    }
  }

  void addToCart(Product product) {
    _cart.add(product);
    notifyListeners();
  }

  void removeFromCart(Product product) {
    _cart.remove(product);
    notifyListeners();
  }

  void removeFromWishlist(Product product) {
    _wishlist.remove(product);
    notifyListeners();
  }
}
