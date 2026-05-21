import 'package:flutter/material.dart';
import 'package:money_saver/constants/app_colors.dart';
import 'package:money_saver/models/account_balance_provider.dart';
import 'package:money_saver/models/transaction_model.dart';
import 'package:money_saver/widgets/dashboard%20main%20widgets/transaction_type_selector.dart';
import 'package:money_saver/widgets/dashboard%20main%20widgets/custom_text_field.dart';
import 'package:money_saver/widgets/dashboard%20main%20widgets/transaction_form_fields.dart';
import 'package:provider/provider.dart';

/// Organism: Hızlı işlem ekleme dialog'u
class QuickTransactionDialog extends StatefulWidget {
  final Function(TransactionModel) onTransactionAdded;

  const QuickTransactionDialog({super.key, required this.onTransactionAdded});

  @override
  State<QuickTransactionDialog> createState() => _QuickTransactionDialogState();
}

class _QuickTransactionDialogState extends State<QuickTransactionDialog> {
  late TextEditingController _titleController;
  late TextEditingController _amountController;

  TransactionType _selectedType = TransactionType.expense;
  TransactionCategory? _selectedCategory;
  PaymentMethod? _selectedPaymentMethod;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController();
    _amountController = TextEditingController();
  }

  @override
  void dispose() {
    _titleController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  void _handleSave() {
    // Validasyon
    if (_titleController.text.isEmpty ||
        _amountController.text.isEmpty ||
        _selectedCategory == null ||
        _selectedPaymentMethod == null) {
      _showErrorSnackBar('Lütfen tüm alanları doldurun!');
      return;
    }

    // Tutarı double'a çevir
    final amount = double.tryParse(_amountController.text);
    if (amount == null || amount <= 0) {
      _showErrorSnackBar('Geçerli bir tutar girin!');
      return;
    }

    // Yeni işlem oluştur
    final newTransaction = TransactionModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: _titleController.text,
      category: _selectedCategory!,
      amount: amount,
      dateTime: DateTime.now(),
      type: _selectedType,
      paymentMethod: _selectedPaymentMethod!,
      icon: _selectedCategory!.icon,
      iconBackgroundColor: _selectedType == TransactionType.expense
          ? const Color(0xFF5E81F4)
          : const Color(0xFF27AE60),
    );

    // Account Balance'ı güncelle
    final balanceProvider = context.read<AccountBalanceProvider>();
    if (_selectedType == TransactionType.income) {
      balanceProvider.addIncome(
        _titleController.text,
        amount,
        description: _selectedCategory!.displayName,
      );
    } else {
      balanceProvider.addExpense(
        _titleController.text,
        amount,
        description: _selectedCategory!.displayName,
        category: _selectedCategory,
      );
    }

    widget.onTransactionAdded(newTransaction);
    Navigator.pop(context);

    _showSuccessSnackBar('İşlem kaydedildi!');
  }

  void _showErrorSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: Colors.orange),
    );
  }

  void _showSuccessSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.green,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      title: _DialogHeader(),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // İşlem Tipi Seçici
            TransactionTypeSelector(
              selectedType: _selectedType,
              onTypeChanged: (type) => setState(() => _selectedType = type),
            ),
            const SizedBox(height: 16),

            // Tutar
            CustomTextField(
              controller: _amountController,
              labelText: 'Tutar',
              prefixText: '\$ ',
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 16),

            // Başlık
            CustomTextField(
              controller: _titleController,
              labelText: 'Başlık',
              hintText: 'Örn: Akşam Yemeği',
            ),
            const SizedBox(height: 16),

            // Kategori
            CategoryDropdown(
              selectedCategory: _selectedCategory,
              onChanged: (category) =>
                  setState(() => _selectedCategory = category),
            ),
            const SizedBox(height: 16),

            // Ödeme Yöntemi
            PaymentMethodDropdown(
              selectedPaymentMethod: _selectedPaymentMethod,
              onChanged: (method) =>
                  setState(() => _selectedPaymentMethod = method),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text('İptal', style: TextStyle(color: Colors.grey[600])),
        ),
        ElevatedButton(
          onPressed: _handleSave,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.quickRecordIconColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          ),
          child: const Text('Kaydet'),
        ),
      ],
    );
  }
}

/// Atom: Dialog başlığı
class _DialogHeader extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppColors.quickRecordIconColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(
            Icons.add_circle,
            color: AppColors.quickRecordIconColor,
            size: 24,
          ),
        ),
        const SizedBox(width: 12),
        const Text(
          'Hızlı Kayıt',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}
