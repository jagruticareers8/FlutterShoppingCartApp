import 'package:drift/drift.dart';

class CacheInfo extends Table {
  TextColumn get key => text()();

  IntColumn get lastUpdated => integer()();

  @override
  Set<Column> get primaryKey => {key};
}