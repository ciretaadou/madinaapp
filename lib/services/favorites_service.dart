import 'package:flutter/material.dart';
import '../models/product.dart';

class FavoritesService extends ChangeNotifier {
  // Singleton pattern
  static final FavoritesService _instance = FavoritesService._internal();
  
  factory FavoritesService() => _instance;
  
  FavoritesService._internal();

  // Liste des produits favoris
  final List<Product> _items = [];

  // Getters
  List<Product> get items => _items;
  
  int get count => _items.length;

  // Méthodes
  void toggleFavorite(Product product) {
    final isAlreadyFavorite = _items.any((item) => item.id == product.id);
    
    if (isAlreadyFavorite) {
      _items.removeWhere((item) => item.id == product.id);
    } else {
      _items.add(product);
    }
    
    notifyListeners();
  }

  bool isFavorite(String productId) {
    return _items.any((item) => item.id == productId);
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }
}
