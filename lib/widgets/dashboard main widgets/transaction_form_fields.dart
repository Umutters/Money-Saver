import 'package:flutter/material.dart';
import 'package:money_saver/models/transaction_model.dart';

/// Molekül: Kategori seçim dropdown'u
class CategoryDropdown extends StatelessWidget {
  final TransactionCategory? selectedCategory;
  final ValueChanged<TransactionCategory?> onChanged;

  const CategoryDropdown({
    super.key,
    required this.selectedCategory,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<TransactionCategory>(
      initialValue: selectedCategory,
      decoration: InputDecoration(
        labelText: 'Kategori',
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        filled: true,
        fillColor: Colors.grey[50],
      ),
      items: TransactionCategory.values.map((category) {
        return DropdownMenuItem(
          value: category,
          child: Row(
            children: [
              Icon(category.icon, size: 20, color: Colors.grey[700]),
              const SizedBox(width: 8),
              Text(category.displayName),
            ],
          ),
        );
      }).toList(),
      onChanged: onChanged,
    );
  }
}

/// Molekül: Ödeme yöntemi seçim dropdown'u
class PaymentMethodDropdown extends StatelessWidget {
  final PaymentMethod? selectedPaymentMethod;
  final ValueChanged<PaymentMethod?> onChanged;

  const PaymentMethodDropdown({
    super.key,
    required this.selectedPaymentMethod,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<PaymentMethod>(
      initialValue: selectedPaymentMethod,
      decoration: InputDecoration(
        labelText: 'Ödeme Yöntemi',
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        filled: true,
        fillColor: Colors.grey[50],
      ),
      items: PaymentMethod.values.map((method) {
        return DropdownMenuItem(value: method, child: Text(method.displayName));
      }).toList(),
      onChanged: onChanged,
    );
  }
}
