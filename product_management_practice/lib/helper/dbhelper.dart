import 'package:flutter/widgets.dart';
import 'package:product_management_practice/models/product.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DbHelper{
  //db constants
  static const String dbName = 'shopping.db';
  static const int dbVersion = 2;

  //Product table constants
  static const String prodTbName = 'products';
  static const String prodColId = 'id';
  static const String prodColName = 'name';
  static const String prodColDes = 'description';
  static const String prodColPrice = 'price';
  static const String prodColImageUrl = 'imageUrl';
  static const String prodColSKU = 'sku';
  static const String prodColFav = 'isFavorite';

  //TODO
  /*
  open db -> db/tables
  insert record
  update record
  delete record
  fetch record
  */ 

  //open db
  static Future<Database> openDb() async{
    var path = join(await getDatabasesPath(), dbName);
    var sql = 
      '''CREATE TABLE IF NOT EXISTS $prodTbName
      ($prodColId INTEGER PRIMARY KEY AUTOINCREMENT,
      $prodColName TEXT NOT NULL,
      $prodColDes TEXT,
      $prodColPrice DECIMAL(14, 4),
      $prodColImageUrl TEXT,
      $prodColSKU TEXT,
      $prodColFav INT
      );''';
    print(sql);
    var database = await openDatabase(
      path,
      version: dbVersion,
      onCreate: (db, version) {
        db.execute(sql);
        print('table $prodTbName created');
      },
      onUpgrade: (db, oldVersion, newVersion) {
        //check
        if (oldVersion > newVersion) return;
        db.execute('DROP TABLE IF EXISTS $prodTbName');
        //recreate the table
        db.execute(sql);
        print('db upgraded');
      }
    );

    return database;
  }

  //insert Product raw
  static void insertProductRaw(Product p)async{
    var db = await openDb();
    var description = p.description ?? "";
    var imageUrl = p.imageUrl ?? "";
    var sku = p.sku ?? "";
    description = "'${description}'";
    imageUrl = "'${imageUrl}'";
    sku = "'${sku}'";
    var insertSql = "INSERT INTO $prodTbName VALUES (NULL, '${p.name}' , ${p.description == null ? 'NULL' : description}, ${p.price}, ${p.imageUrl == null ? 'NULL' : imageUrl}, ${p.sku == null ? 'NULL': sku}, ${p.isFavorite == true ? 1 : 0});";
    print(insertSql);
    var id = await db.rawInsert(insertSql);
    print('insert record with id: $id');
    await db.close();
  }

  //insert Product 
  static void insertProduct(Product p) async {
    var db = await openDb();
    db.insert(prodTbName, {
      prodColName: p.name,
      prodColDes: p.description,
      prodColPrice: p.price,
      prodColImageUrl: p.imageUrl,
      prodColSKU: p.sku,
      prodColFav: p.isFavorite == true ? 1 : 0
    });
    print('inserted');
  }

  //
  static Future<List<Map<String, dynamic>>> queryProductsRaw() async {
    var db = await openDb();
    var result = await db.rawQuery('SELECT * FROM $prodTbName');
    print(result);
    return result;
  }

  //delete product
  static void deleteProduct(int id) async{
    var db = await openDb();
    int iddeleted = await db.delete(prodTbName, where: '$prodColId= ?', whereArgs: [id]);
    print('deleted $iddeleted');
  }
}