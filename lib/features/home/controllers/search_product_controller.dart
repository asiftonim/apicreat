import 'package:get/get.dart';
import '../../../core/services/api_service.dart';
import '../models/add_product_model.dart';


class SearchProductController extends GetxController {
  var products = <AppProduct>[].obs;
  var isLoading = false.obs;

  void search(String query) async {
    try {
      isLoading.value = true;
      final result = await ApiService().searchProducts(query);
      print('Fetched ${result.length} products');
      products.value = result;
    } finally {
      isLoading.value = false;
    }
  }


}
