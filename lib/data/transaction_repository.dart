import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import '../models/transaction.dart';

class TransactionRepository {
  TransactionRepository._();
  static final instance = TransactionRepository._();
  Database? _db;

  Future<Database> get database async {
    if (_db != null) return _db!;
    final location = join(await getDatabasesPath(), 'money_tracker.db');
    _db = await openDatabase(location, version: 1, onCreate: (db, version) async {
      await db.execute('''
        CREATE TABLE transactions (
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          title TEXT NOT NULL,
          type TEXT NOT NULL,
          category TEXT NOT NULL,
          amount REAL NOT NULL,
          date TEXT NOT NULL,
          note TEXT NOT NULL DEFAULT ''
        )
      ''');
    });
    return _db!;
  }

  Future<List<MoneyTransaction>> all() async {
    final db = await database;
    final rows = await db.query('transactions', orderBy: 'date DESC, id DESC');
    return rows.map(MoneyTransaction.fromMap).toList();
  }

  Future<void> save(MoneyTransaction item) async {
    final db = await database;
    if (item.id == null) {
      await db.insert('transactions', item.toMap());
    } else {
      await db.update('transactions', item.toMap(), where: 'id = ?', whereArgs: [item.id]);
    }
  }

  Future<void> delete(int id) async {
    final db = await database;
    await db.delete('transactions', where: 'id = ?', whereArgs: [id]);
  }
}
