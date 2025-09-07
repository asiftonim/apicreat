import 'package:flutter/material.dart';
import '../../../models/add_product_model.dart';


class SearchProductDetailsScreen extends StatelessWidget {
  final AppProduct product;
  SearchProductDetailsScreen({Key? key, required this.product}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(product.title)),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (product.thumbnail.isNotEmpty)
                Image.network(
                  product.thumbnail,
                  height: 250,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              SizedBox(height: 16),
              Text(
                product.title,
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              Text(
                "\$${product.price}",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.green),
              ),
              SizedBox(height: 12),
              if (product.thumbnail != null)
                Text(
                  product.description,
                  style: TextStyle(fontSize: 18),
                ),
              SizedBox(height: 12),
              if (product.brand != null && product.brand!.isNotEmpty)
                Text(
                  "Brand: ${product.brand}",
                  style: TextStyle(fontSize: 46, fontWeight: FontWeight.bold),
                ),

              // Optional: Add more fields if your AppProduct has brand, SKU, reviews, etc.
            ],
          ),
        ),
      ),
    );
  }
}
