import 'package:flutter/material.dart';
import '../models/transaction.dart';
import '../utils/formatters.dart';
import '../widgets/summary_card.dart';
import '../widgets/transaction_tile.dart';

class HomePage extends StatelessWidget {
  final List<MoneyTransaction> transactions;
  final VoidCallback onAdd;
  final VoidCallback onSeeAll;
  final void Function(MoneyTransaction) onEdit;
  const HomePage({super.key, required this.transactions, required this.onAdd,
    required this.onSeeAll, required this.onEdit});

  @override
  Widget build(BuildContext context) {
    final income = totalOf(transactions, 'income');
    final expense = totalOf(transactions, 'expense');
    return ListView(padding: const EdgeInsets.fromLTRB(16, 18, 16, 110), children: [
      const Text('Halo, Selamat Datang! 👋', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
      const Text('Kelola keuanganmu dengan lebih baik', style: TextStyle(color: Color(0xFF64748B))),
      const SizedBox(height: 20),
      Container(
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
          gradient: const LinearGradient(colors: [Color(0xFF27B8FA), Color(0xFF0755D4)],
            begin: Alignment.topLeft, end: Alignment.bottomRight),
          borderRadius: BorderRadius.circular(22),
          boxShadow: [BoxShadow(color: Colors.blue.withValues(alpha: 0.17), blurRadius: 20, offset: const Offset(0, 8))]),
        child: Row(children: [
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Text('Saldo Saat Ini', style: TextStyle(color: Colors.white, fontSize: 14)),
            const SizedBox(height: 10),
            FittedBox(fit: BoxFit.scaleDown, alignment: Alignment.centerLeft,
              child: Text(rupiah(income - expense), style: const TextStyle(
                color: Colors.white, fontSize: 29, fontWeight: FontWeight.w900))),
          ])),
          const SizedBox(width: 8),
          const Icon(Icons.account_balance_wallet, size: 56, color: Color(0xFFFFE26C)),
        ]),
      ),
      const SizedBox(height: 16),
      Row(children: [
        Expanded(child: SummaryCard(title: 'Pemasukan', amount: income, income: true)),
        const SizedBox(width: 10),
        Expanded(child: SummaryCard(title: 'Pengeluaran', amount: expense, income: false)),
      ]),
      const SizedBox(height: 26),
      Row(children: [
        const Expanded(child: Text('Transaksi Terbaru', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800))),
        TextButton(onPressed: onSeeAll, child: const Text('Lihat Semua')),
      ]),
      if (transactions.isEmpty) const _EmptyTransactions(),
      ...transactions.take(5).map((t) => TransactionTile(transaction: t, onEdit: () => onEdit(t))),
      const SizedBox(height: 14),
      OutlinedButton.icon(onPressed: onAdd, icon: const Icon(Icons.add), label: const Text('Tambah Transaksi')),
    ]);
  }
}

class _EmptyTransactions extends StatelessWidget {
  const _EmptyTransactions();
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(28),
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18)),
    child: const Column(children: [
      Icon(Icons.receipt_long_outlined, size: 46, color: Color(0xFF90A4C0)),
      SizedBox(height: 10), Text('Belum ada transaksi', style: TextStyle(fontWeight: FontWeight.w700)),
      Text('Tekan + untuk mencatat pemasukan atau pengeluaran', textAlign: TextAlign.center),
    ]),
  );
}
