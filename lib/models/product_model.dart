class ProductModel {
  final String id;
  final String name;
  final String description;
  final double price;
  final String imagePath;
  final String category;
  final int stock;

  ProductModel({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.imagePath,
    required this.category,
    required this.stock,
  });
}
