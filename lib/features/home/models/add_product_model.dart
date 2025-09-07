class AppProduct {
  final int id;
  final String title;
  final String thumbnail;
  final double price;
  final String description;
  final String? brand;

  AppProduct({
    required this.id,
    required this.title,
    required this.thumbnail,
    required this.price,
    required this.description,
    this.brand,
  });

  factory AppProduct.fromJson(Map<String, dynamic> json) {
    return AppProduct(
      id: json['id'],
      title: json['title'] ?? '',
      thumbnail: json['thumbnail'] ?? '',
      price: (json['price'] ?? 0).toDouble(),
      description: json['description'] ?? '',
      brand: json['brand'],
    );
  }
}
