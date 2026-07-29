class ProductDto {
  final int id;
  final String title;
  final String description;
  // final String category;
  final double price;
  final double rating;
  final int stock;
  final String? brand;
  final String thumbnail;

  ProductDto({
    required this.id,
    required this.title,
    required this.description,
    // required this.category,
    required this.price,
    required this.rating,
    required this.stock,
    this.brand,
    required this.thumbnail,
  });

  factory ProductDto.fromJson(Map<String, dynamic> json) {
    return ProductDto(
      id: json["id"] ?? 0,
      title: json["title"] ?? "",
      description: json["description"] ?? "",
      // category: json["category"] ?? "",
      price: (json["price"] as num?)?.toDouble() ?? 0.0,
      rating: (json["rating"] as num?)?.toDouble() ?? 0.0,
      stock: json["stock"] ?? 0,
      brand: json["brand"],
      thumbnail: json["thumbnail"] ?? "",
    );
  }
}