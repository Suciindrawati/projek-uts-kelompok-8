import 'dart:convert';
import 'package:flutter/material.dart';
import '../models/product.dart';
import '../services/api_service.dart';

class ProductProvider extends ChangeNotifier {
  final ApiService _apiService = ApiService();
  List<Product> _products = [];
  bool _isLoading = false;

  List<Product> get products => _products;
  bool get isLoading => _isLoading;

  Future<void> fetchProducts() async {
    _isLoading = true;
    notifyListeners();

    try {
      final response = await _apiService.get('/products');
      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        _products = data.map((json) => Product.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load products');
      }
    } catch (e) {
      print('Error fetching products: $e');
      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> addProduct(String name, String description, double price, String? imageUrl) async {
    try {
      final response = await _apiService.post('/products', {
        'name': name,
        'description': description,
        'price': price,
        'image_url': imageUrl,
      });

      if (response.statusCode == 201) {
        final newProduct = Product.fromJson(jsonDecode(response.body));
        _products.insert(0, newProduct);
        notifyListeners();
      } else {
        throw Exception('Failed to add product');
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<void> updateProduct(dynamic id, String name, String description, double price, String? imageUrl) async {
    try {
      final response = await _apiService.put('/products/$id', {
        'name': name,
        'description': description,
        'price': price,
        'image_url': imageUrl,
      });

      if (response.statusCode == 200) {
        final updatedProduct = Product.fromJson(jsonDecode(response.body));
        final index = _products.indexWhere((p) => p.id == id);
        if (index != -1) {
          _products[index] = updatedProduct;
          notifyListeners();
        }
      } else {
        throw Exception('Failed to update product');
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<void> deleteProduct(dynamic id) async {
    try {
      final response = await _apiService.delete('/products/$id');
      if (response.statusCode == 200) {
        _products.removeWhere((p) => p.id == id);
        notifyListeners();
      } else {
        throw Exception('Failed to delete product');
      }
    } catch (e) {
      rethrow;
    }
  }
}
