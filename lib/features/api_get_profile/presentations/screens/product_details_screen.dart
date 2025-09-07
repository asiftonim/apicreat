import 'package:flutter/material.dart';
import '../../models/product.dart';


class ProductDetailsScreen extends StatelessWidget {
  final Product product;
  ProductDetailsScreen({Key? key, required this.product}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(product.title)),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image Carousel
            Container(
              height: 250,
              child: PageView.builder(
                itemCount: product.images.length,
                itemBuilder: (context, index) {
                  return Image.network(
                    product.images[index],
                    fit: BoxFit.cover,
                    width: double.infinity,
                  );
                },
              ),
            ),
            Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(product.title,
                      style:
                      TextStyle(fontSize: 40, fontWeight: FontWeight.bold)),
                  SizedBox(height: 8),
                  Text("\$${product.price}",
                      style: TextStyle(
                          fontSize: 24, fontWeight: FontWeight.bold,color: Colors.green)),
                  SizedBox(height: 12),
                  Text(product.description,style:
                  TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  SizedBox(height: 12),
                  if (product.brand != null)
                    Text("Brand: ${product.brand}",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 16),),
                  if (product.sku != null)
                    Text("SKU: ${product.sku}",style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold),),
                  SizedBox(height: 12),
                  Text("Reviews:", style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20)),
                  ...product.reviews.map((review) => Padding(
                    padding: EdgeInsets.symmetric(vertical: 4),
                    child: Text(
                        "${review.reviewerName} (${review.rating}⭐): ${review.comment}"),
                  )),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
