import 'package:dio/dio.dart';
import 'package:learnprovier/lesson2/data/models/product_models.dart';

class ApiService {
  Future getAllProducts() async {
    Dio dio = Dio();
    print("Api service called");
    Response response = await dio.get('https://fakestoreapi.com/products');
    if (response.statusCode == 200) {
      print("Api service success");
      List<ProductModels> products = (response.data as List)
          .map((e) => ProductModels.fromJson(e))
          .toList();
      return products;
    }
  }
}
