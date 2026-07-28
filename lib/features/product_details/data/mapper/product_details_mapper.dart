import '../../domain/entities/product_details.dart';
import '../models/product_details_dto.dart';

extension ProductDetailsMapper on ProductDetailsDto {

  ProductDetails toEntity() {

    return ProductDetails(

      id: id,

      title: title,

      description: description,

      price: price,

      rating: rating,

      stock: stock,

      brand: brand,

      category: category,

      thumbnail: thumbnail,

      images: images,

    );

  }

}