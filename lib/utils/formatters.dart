import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import '../models/transaction.dart';

final rupiahFormat = NumberFormat.currency(locale: 'id_ID', symbol: 'Rp ', decimalDigits: 0);
final dateFormat = DateFormat('dd MMM yyyy', 'id_ID');
String rupiah(num n) => rupiahFormat.format(n);
String tanggal(DateTime d) => dateFormat.format(d);

IconData categoryIcon(String category) {
  switch (category) {
    case 'Makanan': return Icons.restaurant;
    case 'Transportasi': return Icons.directions_car;
    case 'Belanja': return Icons.shopping_cart;
    case 'Gaji': return Icons.work;
    case 'Uang Saku': return Icons.account_balance_wallet;
    case 'Tagihan': return Icons.receipt_long;
    case 'Pendidikan': return Icons.school;
    default: return Icons.more_horiz;
  }
}

const incomeCategories = ['Gaji', 'Uang Saku', 'Freelance', 'Hadiah', 'Lainnya'];
const expenseCategories = ['Makanan', 'Transportasi', 'Belanja', 'Tagihan', 'Pendidikan', 'Lainnya'];

double totalOf(List<MoneyTransaction> list, String type) => list
    .where((t) => t.type == type)
    .fold<double>(0, (sum, item) => sum + item.amount);
