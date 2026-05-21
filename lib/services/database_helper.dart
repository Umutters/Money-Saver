import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/account_balance_model.dart';
import '../models/transaction_model.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  factory DatabaseHelper() => _instance;
  DatabaseHelper._internal();

  static Database? _db;

  Future<Database> get db async {
    if (_db != null) return _db!;
    _db = await _initDb();
    return _db!;
  }

  Future<Database> _initDb() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'money_saver.db');
    return await openDatabase(
      path,
      version: 2,
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
    );
  }

  Future _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE accounts (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        initial_balance REAL,
        current_balance REAL,
        total_income REAL,
        total_expense REAL,
        monthly_yield_percentage REAL
      )
    ''');

    await db.execute('''
      CREATE TABLE transactions (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        account_id INTEGER,
        title TEXT,
        amount REAL,
        is_income INTEGER,
        date INTEGER,
        description TEXT,
        category TEXT,
        FOREIGN KEY(account_id) REFERENCES accounts(id)
      )
    ''');

    // Varsayılan hesap oluştur
    await db.insert('accounts', {
      'id': 1,
      'initial_balance': 0.0,
      'current_balance': 0.0,
      'total_income': 0.0,
      'total_expense': 0.0,
      'monthly_yield_percentage': 0.0,
    });
  }

  Future _onUpgrade(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 2) {
      await db.execute('ALTER TABLE transactions ADD COLUMN category TEXT');
    }
  }

  // ========== ACCOUNT İŞLEMLERİ ==========

  Future<Map<String, dynamic>?> getAccount(int accountId) async {
    final database = await db;
    final results = await database.query(
      'accounts',
      where: 'id = ?',
      whereArgs: [accountId],
    );
    return results.isNotEmpty ? results.first : null;
  }

  Future<void> updateAccount({
    required int accountId,
    required double initialBalance,
    required double currentBalance,
    required double totalIncome,
    required double totalExpense,
    required double monthlyYieldPercentage,
  }) async {
    final database = await db;
    await database.update(
      'accounts',
      {
        'initial_balance': initialBalance,
        'current_balance': currentBalance,
        'total_income': totalIncome,
        'total_expense': totalExpense,
        'monthly_yield_percentage': monthlyYieldPercentage,
      },
      where: 'id = ?',
      whereArgs: [accountId],
    );
  }

  // ========== TRANSACTION İŞLEMLERİ ==========

  Future<int> insertTransaction(
    BalanceTransaction transaction,
    int accountId,
  ) async {
    final database = await db;
    return await database.insert('transactions', {
      'account_id': accountId,
      'title': transaction.title,
      'amount': transaction.amount,
      'is_income': transaction.isIncome ? 1 : 0,
      'date': transaction.date.millisecondsSinceEpoch,
      'description': transaction.description,
      'category': transaction.category?.name,
    });
  }

  Future<List<BalanceTransaction>> getTransactions(int accountId) async {
    final database = await db;
    final results = await database.query(
      'transactions',
      where: 'account_id = ?',
      whereArgs: [accountId],
      orderBy: 'date DESC',
    );

    return results.map((map) {
      final categoryStr = map['category'] as String?;
      return BalanceTransaction(
        id: map['id'].toString(),
        title: map['title'] as String,
        amount: map['amount'] as double,
        isIncome: map['is_income'] == 1,
        date: DateTime.fromMillisecondsSinceEpoch(map['date'] as int),
        description: map['description'] as String?,
        category: categoryStr != null
            ? TransactionCategory.values.firstWhere(
                (e) => e.name == categoryStr,
                orElse: () => TransactionCategory.other,
              )
            : null,
      );
    }).toList();
  }

  Future<void> deleteTransaction(int transactionId) async {
    final database = await db;
    await database.delete(
      'transactions',
      where: 'id = ?',
      whereArgs: [transactionId],
    );
  }

  Future<void> deleteAllTransactions(int accountId) async {
    final database = await db;
    await database.delete(
      'transactions',
      where: 'account_id = ?',
      whereArgs: [accountId],
    );
  }

  // Veritabanını sıfırla (test için)
  Future<void> clearDatabase() async {
    final database = await db;
    await database.delete('transactions');
    await database.delete('accounts');

    // Varsayılan hesabı yeniden oluştur
    await database.insert('accounts', {
      'id': 1,
      'initial_balance': 0.0,
      'current_balance': 0.0,
      'total_income': 0.0,
      'total_expense': 0.0,
      'monthly_yield_percentage': 0.0,
    });
  }
}
