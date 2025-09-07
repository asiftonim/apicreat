import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../features/api_get_profile/models/product.dart';
import '../../features/home/models/add_product_model.dart';


class ApiService {
  static const String baseUrl = "https://dummyjson.com/products";

  // সব প্রোডাক্ট আনবে
  Future<List<Product>> fetchAllProducts() async {
    try {
      final response = await http.get(Uri.parse(baseUrl));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        List products = data['products']; // এখানে সব প্রোডাক্ট আছে
        return products.map((e) => Product.fromJson(e)).toList();
      } else {
        print("Error: ${response.statusCode}");
        return [];
      }
    } catch (e) {
      print("Error fetching products: $e");
      return [];
    }
  }
  // Search products
  Future<List<AppProduct>> searchProducts(String query) async {
    final url = "https://dummyjson.com/products/search?q=$query";
    final response = await http.get(Uri.parse(url));

    print('Status code: ${response.statusCode}');
    print('Response body: ${response.body}');

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      print('Products list: ${data['products']}');
      List products = data['products'];
      return products.map((e) => AppProduct.fromJson(e)).toList();
    } else {
      throw Exception("Failed to fetch products");
    }
  }



}
