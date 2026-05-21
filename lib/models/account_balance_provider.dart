import 'package:flutter/foundation.dart';
import 'account_balance_model.dart';
import 'transaction_model.dart';
import '../services/database_helper.dart';

class AccountBalanceProvider extends ChangeNotifier {
  final AccountBalance _accountBalance;
  final int _accountId = 1; // Varsayılan hesap ID'si
  final DatabaseHelper _dbHelper = DatabaseHelper();

  AccountBalanceProvider(this._accountBalance) {
    _loadFromDatabase();
  }

  // Getter
  AccountBalance get accountBalance => _accountBalance;

  double get currentBalance => _accountBalance.currentBalance;
  double get initialBalance => _accountBalance.initialBalance;
  double get totalIncome => _accountBalance.totalIncome;
  double get totalExpense => _accountBalance.totalExpense;
  double get monthlyYieldPercentage => _accountBalance.monthlyYieldPercentage;
  List<BalanceTransaction> get transactions => _accountBalance.transactions;

  // Veritabanından verileri yükle
  Future<void> _loadFromDatabase() async {
    try {
      final accountData = await _dbHelper.getAccount(_accountId);
      if (accountData != null) {
        _accountBalance.updateInitialBalance(
          accountData['initial_balance'] as double,
        );
      }

      final transactions = await _dbHelper.getTransactions(_accountId);
      _accountBalance.transactions.clear();
      _accountBalance.transactions.addAll(transactions);

      notifyListeners();
    } catch (e) {
      debugPrint('Veritabanından yükleme hatası: $e');
    }
  }

  // Veritabanını güncelle
  Future<void> _saveToDatabase() async {
    try {
      await _dbHelper.updateAccount(
        accountId: _accountId,
        initialBalance: _accountBalance.initialBalance,
        currentBalance: _accountBalance.currentBalance,
        totalIncome: _accountBalance.totalIncome,
        totalExpense: _accountBalance.totalExpense,
        monthlyYieldPercentage: _accountBalance.monthlyYieldPercentage,
      );
    } catch (e) {
      debugPrint('Veritabanına kaydetme hatası: $e');
    }
  }

  // Başlangıç bakiyesini ayarla (maaş)
  Future<void> setInitialBalance(double amount) async {
    _accountBalance.updateInitialBalance(amount);
    _accountBalance.transactions.clear();
    await _dbHelper.deleteAllTransactions(_accountId);
    await _saveToDatabase();
    notifyListeners();
  }

  // Gelir ekle
  Future<void> addIncome(
    String title,
    double amount, {
    String? description,
  }) async {
    final transaction = BalanceTransaction(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
      amount: amount,
      isIncome: true,
      date: DateTime.now(),
      description: description,
    );
    _accountBalance.addTransaction(transaction);
    await _dbHelper.insertTransaction(transaction, _accountId);
    await _saveToDatabase();
    notifyListeners();
  }

  Future<void> addExpense(
    String title,
    double amount, {
    String? description,
    TransactionCategory? category,
  }) async {
    final transaction = BalanceTransaction(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
      amount: amount,
      isIncome: false,
      date: DateTime.now(),
      description: description,
      category: category,
    );
    _accountBalance.addTransaction(transaction);
    await _dbHelper.insertTransaction(transaction, _accountId);
    await _saveToDatabase();
    notifyListeners();
  }

  // Varsayılan hesap
  static AccountBalanceProvider getDefault() {
    return AccountBalanceProvider(
      AccountBalance(
        initialBalance: 00.00, // Başlangıç maaşı
        transactions: [], // Boş işlem listesi
      ),
    );
  }

  // Toplam işlem sayısı
  int get transactionCount => _accountBalance.transactions.length;
}
