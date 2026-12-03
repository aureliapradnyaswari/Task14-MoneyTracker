import 'package:flutter/material.dart';
import '../models/transaction.dart';
import '../widgets/transaction_tile.dart';

class TransactionsPage extends StatefulWidget {
  final List<MoneyTransaction> transactions;
  final void Function(MoneyTransaction) onEdit;
  final void Function(MoneyTransaction) onDelete;
  const TransactionsPage({super.key, required this.transactions, required this.onEdit,
    required this.onDelete});

  @override
  State<TransactionsPage> createState() => _TransactionsPageState();
}

class _TransactionsPageState extends State<TransactionsPage> {
  String filter = 'all';

  @override
  Widget build(BuildContext context) {
    final visible = widget.transactions.where((t) => filter == 'all' || t.type == filter).toList();
    return ListView(padding: const EdgeInsets.fromLTRB(16, 18, 16, 110), children: [
      const Text('Daftar Transaksi', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
      const SizedBox(height: 12),
      SingleChildScrollView(scrollDirection: Axis.horizontal,
        child: Row(children: [
          _chip('all', 'Semua'), const SizedBox(width: 8),
          _chip('income', 'Pemasukan'), const SizedBox(width: 8),
          _chip('expense', 'Pengeluaran'),
        ])),
      const SizedBox(height: 18),
      if (visible.isEmpty) const Padding(padding: EdgeInsets.all(36),
        child: Center(child: Text('Tidak ada transaksi untuk filter ini.'))),
      ...visible.map((t) => TransactionTile(transaction: t,
        onEdit: () => widget.onEdit(t), onDelete: () => widget.onDelete(t))),
    ]);
  }

  Widget _chip(String value, String text) => ChoiceChip(
    label: Text(text), selected: filter == value,
    selectedColor: const Color(0xFFCCDDFF),
    onSelected: (_) => setState(() => filter = value),
  );
}
