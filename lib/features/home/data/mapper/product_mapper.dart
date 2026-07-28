import '../../domain/entities/product.dart';
import '../models/product_dto.dart';

extension ProductMapper on ProductDto {

  Product toEntity() {

    return Product(

      id: id,

      title: title,

      description: description,

      price: price,

      thumbnail: thumbnail,

      rating: rating,

      stock: stock,

      brand: brand ?? "",

    );

  }

}

extension ProductListMapper on List<ProductDto> {

  List<Product> toEntityList() {

    return map((e) => e.toEntity()).toList();

  }

}