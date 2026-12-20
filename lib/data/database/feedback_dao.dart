import '../models/feedback_entry.dart';
import 'app_database.dart';

class FeedbackDao {
  FeedbackDao(this._database);

  final AppDatabase _database;

  Future<int> insert(FeedbackEntry entry) async {
    final db = await _database.database;
    return db.insert('feedback', entry.toMap());
  }

  Future<List<FeedbackEntry>> getAll() async {
    final db = await _database.database;
    final rows = await db.query('feedback', orderBy: 'id ASC');
    return rows.map(FeedbackEntry.fromMap).toList(growable: false);
  }
}
