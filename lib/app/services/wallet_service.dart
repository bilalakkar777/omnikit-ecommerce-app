import 'package:flutter/foundation.dart';

/// Wallet Transaction Type
enum TransactionType { topUp, payment, refund }

/// Wallet Transaction Model
class WalletTransaction {
  final String id;
  final TransactionType type;
  final double amount;
  final String description;
  final DateTime date;

  const WalletTransaction({
    required this.id,
    required this.type,
    required this.amount,
    required this.description,
    required this.date,
  });
}

/// Wallet Service for balance management
class WalletService extends ChangeNotifier {
  static final WalletService _instance = WalletService._internal();
  factory WalletService() => _instance;
  WalletService._internal();

  double _balance = 50.00; // Starting balance
  final List<WalletTransaction> _transactions = [
    WalletTransaction(
      id: 't1',
      type: TransactionType.topUp,
      amount: 50.00,
      description: 'Initial top-up',
      date: DateTime.now().subtract(const Duration(days: 7)),
    ),
  ];

  double get balance => _balance;
  List<WalletTransaction> get transactions => List.unmodifiable(_transactions);

  /// Top up wallet
  void topUp(double amount) {
    _balance += amount;
    _transactions.insert(
      0,
      WalletTransaction(
        id: 't${_transactions.length + 1}',
        type: TransactionType.topUp,
        amount: amount,
        description: 'Wallet top-up',
        date: DateTime.now(),
      ),
    );
    notifyListeners();
  }

  /// Pay from wallet
  bool pay(double amount, {String description = 'Purchase'}) {
    if (amount > _balance) return false;
    _balance -= amount;
    _transactions.insert(
      0,
      WalletTransaction(
        id: 't${_transactions.length + 1}',
        type: TransactionType.payment,
        amount: amount,
        description: description,
        date: DateTime.now(),
      ),
    );
    notifyListeners();
    return true;
  }

  /// Refund to wallet
  void refund(double amount, {String description = 'Order refund'}) {
    _balance += amount;
    _transactions.insert(
      0,
      WalletTransaction(
        id: 't${_transactions.length + 1}',
        type: TransactionType.refund,
        amount: amount,
        description: description,
        date: DateTime.now(),
      ),
    );
    notifyListeners();
  }

  /// Check if can afford amount
  bool canAfford(double amount) => _balance >= amount;
}
