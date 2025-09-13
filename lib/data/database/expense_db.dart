import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/expense.dart';

class ExpenseDb {
  static Database? _db;
  static const String tableName = 'expenses';

  static Future<Database> getDb() async {
    if (_db != null) return _db!;
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'expense.db');
    _db = await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
					CREATE TABLE $tableName (
						id INTEGER PRIMARY KEY AUTOINCREMENT,
						name TEXT,
						category TEXT,
						date TEXT,
						amount REAL
					)
				''');
      },
    );
    return _db!;
  }

  static Future<int> insertExpense(Expense expense) async {
    final db = await getDb();
    return await db.insert(tableName, expense.toMap());
  }

  static Future<List<Expense>> getAllExpenses() async {
    final db = await getDb();
    final maps = await db.query(tableName, orderBy: 'date DESC');
    return maps.map((e) => Expense.fromMap(e)).toList();
  }
}
