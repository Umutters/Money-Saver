import 'package:flutter/material.dart';
import 'package:money_saver/models/transaction_model.dart';

/// Atomik bileşen: İşlem tipi seçici (Gider/Gelir)
class TransactionTypeSelector extends StatelessWidget {
  final TransactionType selectedType;
  final ValueChanged<TransactionType> onTypeChanged;

  const TransactionTypeSelector({
    super.key,
    required this.selectedType,
    required this.onTypeChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _TransactionTypeButton(
            label: 'Gider',
            icon: Icons.arrow_upward,
            color: Colors.red,
            isSelected: selectedType == TransactionType.expense,
            onPressed: () => onTypeChanged(TransactionType.expense),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _TransactionTypeButton(
            label: 'Gelir',
            icon: Icons.arrow_downward,
            color: Colors.green,
            isSelected: selectedType == TransactionType.income,
            onPressed: () => onTypeChanged(TransactionType.income),
          ),
        ),
      ],
    );
  }
}

/// Atom: Tekil işlem tipi butonu
class _TransactionTypeButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color color;
  final bool isSelected;
  final VoidCallback onPressed;

  const _TransactionTypeButton({
    required this.label,
    required this.icon,
    required this.color,
    required this.isSelected,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, size: 20),
      label: Text(label),
      style: OutlinedButton.styleFrom(
        foregroundColor: isSelected ? Colors.white : color,
        backgroundColor: isSelected ? color : Colors.transparent,
        side: BorderSide(color: color),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        padding: const EdgeInsets.symmetric(vertical: 12),
      ),
    );
  }
}
