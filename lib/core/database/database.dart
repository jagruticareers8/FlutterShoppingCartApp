import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../../features/home/data/local/product_table.dart';
import 'cache_table.dart';

part 'database.g.dart';

@DriftDatabase(
  tables: [
    ProductLocal,
    CacheInfo,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  //==========================
  // Product Queries
  //==========================

  Future<List<ProductLocalData>> getAllProducts() {
    return select(productLocal).get();
  }

  Future<ProductLocalData?> getProductById(int id) {
    return (select(productLocal)
      ..where((tbl) => tbl.id.equals(id)))
        .getSingleOrNull();
  }

  Future<void> insertProducts(
      List<ProductLocalCompanion> products,
      ) async {
    print("Insert Count = ${products.length}");
    await batch((batch) {
      batch.insertAll(
        productLocal,
        products,
        mode: InsertMode.insertOrReplace,
      );
    });
    print("Insert Success");
  }

  Future<void> insertProduct(
      ProductLocalCompanion product,
      ) async {
    await into(productLocal).insert(
      product,
      mode: InsertMode.insertOrReplace,
    );
  }

  Future<void> clearProducts() async {
    await delete(productLocal).go();
  }

  Future<void> updateCache(String key) async {
    await into(cacheInfo).insertOnConflictUpdate(
      CacheInfoCompanion(
        key: Value(key),
        lastUpdated: Value(
          DateTime.now().millisecondsSinceEpoch,
        ),
      ),
    );
  }

  Future<int?> getLastUpdated(String key) async {
    final result = await (select(cacheInfo)
      ..where((tbl) => tbl.key.equals(key)))
        .getSingleOrNull();

    return result?.lastUpdated;
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();

    final file = File(
      p.join(
        dbFolder.path,
        'shopping_cart.db',
      ),
    );

    return NativeDatabase.createInBackground(file);
  });
}