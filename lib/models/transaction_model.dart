import 'package:flutter/material.dart';

enum TransactionType {
  expense, // Gider
  income, // Gelir
}

enum TransactionCategory {
  food, // Yemek
  transport, // Ulaşım
  shopping, // Alışveriş
  entertainment, // Eğlence
  bills, // Faturalar
  health, // Sağlık
  education, // Eğitim
  other, // Diğer
}

enum PaymentMethod {
  bankCard, // Banka Kartı
  savingsAccount, // Birikim Hesabı
  contactless, // Temazsız
  cash, // Nakit
  creditCard, // Kredi Kartı
}

// Extension: Enum'ları string'e çevir
extension TransactionCategoryExtension on TransactionCategory {
  String get displayName {
    switch (this) {
      case TransactionCategory.food:
        return 'Yemek';
      case TransactionCategory.transport:
        return 'Ulaşım';
      case TransactionCategory.shopping:
        return 'Alışveriş';
      case TransactionCategory.entertainment:
        return 'Eğlence';
      case TransactionCategory.bills:
        return 'Faturalar';
      case TransactionCategory.health:
        return 'Sağlık';
      case TransactionCategory.education:
        return 'Eğitim';
      case TransactionCategory.other:
        return 'Diğer';
    }
  }

  IconData get icon {
    switch (this) {
      case TransactionCategory.food:
        return Icons.restaurant;
      case TransactionCategory.transport:
        return Icons.directions_bus;
      case TransactionCategory.shopping:
        return Icons.shopping_bag;
      case TransactionCategory.entertainment:
        return Icons.movie;
      case TransactionCategory.bills:
        return Icons.receipt;
      case TransactionCategory.health:
        return Icons.medical_services;
      case TransactionCategory.education:
        return Icons.school;
      case TransactionCategory.other:
        return Icons.more_horiz;
    }
  }
}

extension PaymentMethodExtension on PaymentMethod {
  String get displayName {
    switch (this) {
      case PaymentMethod.bankCard:
        return 'Banka Kartı';
      case PaymentMethod.savingsAccount:
        return 'Birikim Hesabı';
      case PaymentMethod.contactless:
        return 'Temassız';
      case PaymentMethod.cash:
        return 'Nakit';
      case PaymentMethod.creditCard:
        return 'Kredi Kartı';
    }
  }
}

class TransactionModel {
  final String? id;
  final String? title;
  final TransactionCategory? category;
  final double? amount;
  final DateTime? dateTime;
  final TransactionType? type;
  final PaymentMethod? paymentMethod;
  final IconData? icon;
  final Color? iconBackgroundColor;

  TransactionModel({
    this.id,
    required this.title,
    required this.category,
    required this.amount,
    required this.dateTime,
    required this.type,
    required this.paymentMethod,
    required this.icon,
    required this.iconBackgroundColor,
  });

  // Zaman farkını hesapla (Bugün, Dün, tarih vb.)
  String get timeDisplay {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final transactionDate = DateTime(
      dateTime!.year,
      dateTime!.month,
      dateTime!.day,
    );
    final difference = today.difference(transactionDate).inDays;

    if (difference == 0) {
      // Bugün ise saat göster
      return '${dateTime!.hour.toString().padLeft(2, '0')}:${dateTime!.minute.toString().padLeft(2, '0')}';
    } else if (difference == 1) {
      return 'Dün';
    } else if (difference < 7) {
      return '$difference gün önce';
    } else {
      return '${dateTime!.day}/${dateTime!.month}/${dateTime!.year}';
    }
  }

  // Ödeme yöntemi metni
  String get paymentMethodText {
    switch (paymentMethod) {
      case PaymentMethod.bankCard:
        return 'BANKA KARTI';
      case PaymentMethod.savingsAccount:
        return 'BİRİKİM HESABI';
      case PaymentMethod.contactless:
        return 'TEMAZSIZ';
      case PaymentMethod.cash:
        return 'NAKİT';
      case PaymentMethod.creditCard:
        return 'KREDİ KARTI';
      default:
        return '';
    }
  }

  // Tutar formatı (+/-$amount)
  String get formattedAmount {
    final sign = type == TransactionType.income ? '+' : '-';
    return '$sign\$${amount!.toStringAsFixed(2)}';
  }

  // Tutar rengi
  Color get amountColor {
    return type == TransactionType.income
        ? const Color(0xFF00C853) // Yeşil - gelir
        : const Color(0xFFD32F2F); // Kırmızı - gider
  }
}
