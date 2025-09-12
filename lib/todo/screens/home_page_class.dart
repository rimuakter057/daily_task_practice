

class Product {
  final String? imageUrl;
  final String name;
  final String brand;
  final double rating;
  final int reviewCount;
  final double price;

  Product({
    this.imageUrl,
    required this.name,
    required this.brand,
    required this.rating,
    required this.reviewCount,
    required this.price,
  });
}