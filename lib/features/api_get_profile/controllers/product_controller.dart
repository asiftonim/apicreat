import 'package:get/get.dart';
import '../../../core/services/api_service.dart';
import '../models/product.dart';


class ProductController extends GetxController {
  var productList = <Product>[].obs;
  var isLoading = false.obs;

  final ApiService apiService = ApiService();
  @override
  void onInit() {
    super.onInit();
    loadAllProducts();
  }
  Future<void> loadAllProducts() async {
    isLoading.value = true;
    productList.value = await apiService.fetchAllProducts();
    isLoading.value = false;
  }
}



