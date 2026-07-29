import 'package:drift/drift.dart';

class ProductLocal extends Table {
  // Primary Key (DummyJSON Product ID)
  IntColumn get id => integer()();

  // Product Name
  TextColumn get title => text()();

  // Description
  TextColumn get description => text()();

  // Category
  // TextColumn get category => text()();

  // Brand
  TextColumn get brand => text()();

  // Price
  RealColumn get price => real()();

  // Discount Percentage
  // RealColumn get discountPercentage => real()();

  // Rating
  RealColumn get rating => real()();

  // Stock
  IntColumn get stock => integer()();

  // Thumbnail
  TextColumn get thumbnail => text()();

  @override
  Set<Column> get primaryKey => {id};
}