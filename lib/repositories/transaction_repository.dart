import 'package:sqflite/sqflite.dart';
import '../database/database_helper.dart';
import '../models/transaction.dart';

class TransactionRepository {
  Future<List<MoneyTransaction>> getAll() async {
    final db = await DatabaseHelper.instance.database;
    final rows = await db.query('transactions', orderBy: 'date DESC, id DESC');
    return rows.map(MoneyTransaction.fromMap).toList();
  }

  Future<void> insert(MoneyTransaction transaction) async {
    final db = await DatabaseHelper.instance.database;
    await db.insert('transactions', transaction.toMap(),
        conflictAlgorithm: ConflictAlgorithm.abort);
  }

  Future<void> update(MoneyTransaction transaction) async {
    if (transaction.id == null) throw ArgumentError('Transaction ID required');
    final db = await DatabaseHelper.instance.database;
    await db.update('transactions', transaction.toMap(),
        where: 'id = ?', whereArgs: [transaction.id]);
  }

  Future<void> delete(int id) async {
    final db = await DatabaseHelper.instance.database;
    await db.delete('transactions', where: 'id = ?', whereArgs: [id]);
  }
}
