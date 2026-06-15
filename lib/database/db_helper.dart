import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:sembast/sembast.dart';
import 'package:sembast_web/sembast_web.dart';
import 'package:sembast/sembast_io.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import '../models/producto.dart';

class DBHelper {
  static Database? _db;
  static final StoreRef<String, Map<String, Object?>> _store =
      StoreRef<String, Map<String, Object?>>('productos');

  static Future<Database> get database async {
    if (_db != null) return _db!;
    if (kIsWeb) {
      _db = await databaseFactoryWeb.openDatabase('anglow_db');
    } else {
      final dir = await getApplicationDocumentsDirectory();
      final path = p.join(dir.path, 'anglow_db.db');
      _db = await databaseFactoryIo.openDatabase(path);
    }
    return _db!;
  }

  static Future<void> insertar(Producto prod) async {
    final db = await database;
    await _store.record(prod.id).put(db, {
      'nombre': prod.nombre,
      'descripcion': prod.descripcion,
      'precio': prod.precio,
      'cantidad': prod.cantidad,
    });
  }

  static Future<List<Producto>> obtenerTodos() async {
    final db = await database;
    final registros = await _store.find(db);
    return registros.map((r) => Producto(
      id: r.key,
      nombre: r.value['nombre'] as String,
      descripcion: r.value['descripcion'] as String,
      precio: (r.value['precio'] as num).toDouble(),
      cantidad: r.value['cantidad'] as int,
    )).toList();
  }

  static Future<void> actualizar(Producto prod) async {
    final db = await database;
    await _store.record(prod.id).put(db, {
      'nombre': prod.nombre,
      'descripcion': prod.descripcion,
      'precio': prod.precio,
      'cantidad': prod.cantidad,
    });
  }

  static Future<void> eliminar(String id) async {
    final db = await database;
    await _store.record(id).delete(db);
  }
}