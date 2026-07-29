import 'package:drift/drift.dart';

import '../../../../core/database/database.dart';
import '../../domain/entities/product.dart';
import '../models/product_dto.dart';

/// ===============================================
/// ProductDto -> Drift Companion
/// ===============================================
extension ProductDtoMapper on ProductDto {
  ProductLocalCompanion toCompanion() {
    return ProductLocalCompanion(
      id: Value(id),
      title: Value(title),
      description: Value(description),
      // category: Value(category),
      brand: Value(brand?? ""),
      price: Value(price.toDouble()),
      // discountPercentage: const Value(0),
      rating: Value(rating.toDouble()),
      stock: Value(stock),
      thumbnail: Value(thumbnail),
    );
  }
}

/// ===============================================
/// Drift Row -> Domain Entity
/// ===============================================
extension ProductLocalMapper on ProductLocalData {
  Product toEntity() {
    return Product(
      id: id,
      title: title,
      description: description,
      // category: category,
      brand: brand,
      price: price,
      // discountPercentage: 0,
      rating: rating,
      stock: stock,
      thumbnail: thumbnail,
    );
  }
}