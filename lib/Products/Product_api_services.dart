import 'dart:convert';
import 'package:http/http.dart' as http;
import 'Product_model.dart';

class ProductApi {
  Future<List<Product>> fetchProducts() async {
    try {final url = Uri.parse("https://dummyjson.com/products");
    final response = await http.get(url);
    if (response.statusCode ==200){
      final body = jsonDecode(response.body);
      List<dynamic> data = body['products'];
      print(response.body);
      if (data.isNotEmpty) {
        return data.map((item) => Product.fromJson(item)).toList();
      } else {
        return [];
      }
    } else {
      throw Exception('Failed to load products');
    }
    } catch (e) {
      throw Exception('Error fetching products: $e' );
    }
  }
}
