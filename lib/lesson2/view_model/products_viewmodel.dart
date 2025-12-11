import 'package:flutter/material.dart';
import 'package:learnprovier/lesson2/data/models/product_models.dart';
import 'package:learnprovier/lesson2/service/api_service/api_service.dart';

class ProductsViewModel extends ChangeNotifier {
  List<ProductModels> products = [];
  void getAllProducts() async {
    products = await ApiService().getAllProducts();
    notifyListeners();
  }
}
