import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/usuario.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('usuarios.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future<void> _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE usuarios (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nombre TEXT NOT NULL,
        email TEXT NOT NULL,
        telefono TEXT NOT NULL
      )
    ''');
  }

  // INSERT
  Future<int> insertUsuario(Usuario usuario) async {
  final db = await database;
  return await db.insert('usuarios', usuario.toMap());
  }
 
  // GET LAST USER
  Future<Usuario?> getLastUsuario() async {
    final db = await instance.database;

    final maps = await db.query(
      'usuarios',
      orderBy: 'id DESC',
      limit: 1,
    );

    if (maps.isEmpty) return null;
    return Usuario.fromMap(maps.first);
  }
}