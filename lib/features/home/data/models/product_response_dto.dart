import 'product_dto.dart';

class ProductResponseDto {
  final List<ProductDto> products;
  final int total;
  final int skip;
  final int limit;

  ProductResponseDto({
    required this.products,
    required this.total,
    required this.skip,
    required this.limit,
  });

  factory ProductResponseDto.fromJson(Map<String, dynamic> json) {
    return ProductResponseDto(
      products: (json["products"] as List)
          .map((e) => ProductDto.fromJson(e))
          .toList(),
      total: json["total"] ?? 0,
      skip: json["skip"] ?? 0,
      limit: json["limit"] ?? 0,
    );
  }
}