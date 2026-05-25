import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class TransactionModel {
  final String icon;
  final String name;
  final String subtitle;
  final String amount;
  final bool isCredit;

  const TransactionModel({
    required this.icon,
    required this.name,
    required this.subtitle,
    required this.amount,
    required this.isCredit,
  });

  Color get amountColor => isCredit ? AppColors.green : AppColors.red2;

  static const List<TransactionModel> defaults = [
    TransactionModel(icon: '↗', name: 'Ahmad Khan',    subtitle: 'HBL · Pakistan', amount: '- £500.00',    isCredit: false),
    TransactionModel(icon: '↙', name: 'Salary Credit', subtitle: 'Employer',       amount: '+ £3,200.00',  isCredit: true),
    TransactionModel(icon: '↗', name: 'Fatima Ali',    subtitle: 'AED · UAE',      amount: '- د.إ 2,000', isCredit: false),
    TransactionModel(icon: '↗', name: 'Tesco',         subtitle: 'Card spend',     amount: '- £45.50',     isCredit: false),
  ];
}
