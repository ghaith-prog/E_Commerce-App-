import 'package:ecommerce_application_/constants.dart';
import 'package:ecommerce_application_/model/cart_product_model.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class CartDatabaseHelper {
  CartDatabaseHelper._();
  static final CartDatabaseHelper db = CartDatabaseHelper._();
  Database? _database;

  Future<Database> get database async {
    // Use a nullable backing field to avoid LateInitializationError
    if (_database != null) return _database!;
    _database = await initDB();
    return _database!;
  }

  initDB() async {
    String path = join(await getDatabasesPath(), "CartProduct.db");
    return await openDatabase(
      path,
      version: 1,
      onCreate: (Database db, int version) async {
        // Ensure commas between column definitions and include productId
        await db.execute(''' CREATE TABLE $tableCartProduct (
          $columnName TEXT NOT NULL,
          $columnImage TEXT NOT NULL,
          $columnPrice TEXT NOT NULL,
          $columnQuantity INTEGER NOT NULL,
          $columnProductId TEXT NOT NULL
        )''');
      },
    );
  }
  insert(CartProductModel model) async {
    final db = await database;
    await db.insert(tableCartProduct, model.toJson(),
        conflictAlgorithm: ConflictAlgorithm.replace);
  }
Future<List<CartProductModel>>  getallProducts() async {
    final db = await database;
    List<Map> maps = await db.query(tableCartProduct);
    List<CartProductModel> list = maps.isNotEmpty
        ? maps.map((product) => CartProductModel.fromJson(product)).toList()
        : [];
    return list;
  }
  updateProduct(CartProductModel model) async {
    final db = await database;
  return  await db.update(tableCartProduct, model.toJson(),
        where: "$columnProductId = ?", whereArgs: [model.productId]);
  }
}
