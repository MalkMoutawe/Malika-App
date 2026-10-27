class ProductModel {
  String id;
  String name;
  String description;
  String coverPictureUrl;
  double price;
  int stock;
  String color;
  List<String> categories;

  ProductModel({
    required this.id,
    required this.name,
    required this.description,
    required this.coverPictureUrl,
    required this.price,
    required this.stock,
    required this.color,
    required this.categories,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      coverPictureUrl: json['coverPictureUrl'] ?? '',
      price: (json['price'] ?? 0).toDouble(),
      stock: json['stock'] ?? 0,
      color: json['color'] ?? '',
      categories: List<String>.from(json['categories'] ?? []),
    );
  }
}