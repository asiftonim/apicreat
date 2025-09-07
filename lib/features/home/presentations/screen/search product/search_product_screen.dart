import 'package:api/features/home/controllers/search_product_controller.dart';
import 'package:api/features/home/presentations/screen/search%20product/search_product_details.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../api_get_profile/presentations/screens/product_details_screen.dart';
import '../../../models/add_product_model.dart';

class SearchProductPage extends StatelessWidget {
  final SearchProductController controller = Get.put(SearchProductController());
  final TextEditingController searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Search Product")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: searchController,
              decoration: InputDecoration(
                hintText: "Search product",
                suffixIcon: IconButton(
                  icon: Icon(Icons.search),
                  onPressed: () {
                    controller.search(searchController.text);
                  },
                ),
              ),
            ),
            SizedBox(height: 20),
            Expanded(
              child: Obx(() {
                if (controller.isLoading.value) {
                  return Center(child: CircularProgressIndicator());
                }
                if (controller.products.isEmpty) {
                  return Center(child: Text("No products found"));
                }
                return ListView.builder(
                  itemCount: controller.products.length,
                  itemBuilder: (context, index) {
                    final AppProduct product = controller.products[index];
                    return ListTile(
                      leading: Image.network(product.thumbnail, width: 50, height: 50),
                      title: Text(product.title),
                      subtitle: Text("\$${product.price}"),
                      onTap: () {
                        // ProductDetailsScreen এ navigate করা
                        Get.to(() => SearchProductDetailsScreen(product: product));
                      },
                    );
                  },
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}


