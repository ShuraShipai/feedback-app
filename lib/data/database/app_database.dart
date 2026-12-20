import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';

class AppDatabase {
  static const _name = 'fieldnote_feedback.db';
  static const _version = 1;
  Database? _instance;

  Future<Database> get database async {
    if (_instance != null) return _instance!;
    final root = await getDatabasesPath();
    _instance = await openDatabase(
      p.join(root, _name),
      version: _version,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE feedback (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            device_owner TEXT NOT NULL,
            user_name TEXT NOT NULL,
            user_email TEXT NOT NULL,
            user_phone TEXT NOT NULL,
            bug_title TEXT NOT NULL,
            user_device TEXT NOT NULL,
            description TEXT NOT NULL,
            media_links TEXT NOT NULL,
            created_at TEXT NOT NULL
          )
        ''');
      },
    );
    return _instance!;
  }
}
