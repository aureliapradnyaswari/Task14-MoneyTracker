import 'package:flutter/material.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'data/transaction_repository.dart';
import 'models/transaction.dart';
import 'pages/analytics_page.dart';
import 'pages/home_page.dart';
import 'pages/profile_page.dart';
import 'pages/transaction_form_page.dart';
import 'pages/transactions_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('id_ID');
  runApp(const MoneyTrackerApp());
}

class MoneyTrackerApp extends StatelessWidget {
  const MoneyTrackerApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Money Tracker',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: const Color(0xFFF5F8FC),
      colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1565E8)),
      appBarTheme: const AppBarTheme(backgroundColor: Color(0xFF0963DD),
        foregroundColor: Colors.white, elevation: 0),
      inputDecorationTheme: InputDecorationTheme(
        filled: true, fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFD6E2F0))),
      ),
      filledButtonTheme: FilledButtonThemeData(style: FilledButton.styleFrom(
        minimumSize: const Size(double.infinity, 52),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)))),
    ),
    home: const AppShell(),
  );
}

class AppShell extends StatefulWidget {
  const AppShell({super.key});
  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int tab = 0;
  bool loading = true;
  List<MoneyTransaction> transactions = [];

  @override
  void initState() { super.initState(); refresh(); }

  Future<void> refresh() async {
    try {
      final all = await TransactionRepository.instance.all();
      if (!mounted) return;
      setState(() { transactions = all; loading = false; });
    } catch (e) {
      if (!mounted) return;
      setState(() => loading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Gagal memuat transaksi: $e')));
    }
  }

  Future<void> openForm([MoneyTransaction? transaction]) async {
    final updated = await Navigator.of(context).push<bool>(
      MaterialPageRoute(builder: (_) => TransactionFormPage(transaction: transaction)));
    if (updated == true) await refresh();
  }

  Future<void> deleteTransaction(MoneyTransaction transaction) async {
    final confirmed = await showDialog<bool>(context: context, builder: (context) => AlertDialog(
      title: const Text('Hapus Transaksi?'),
      content: Text('Hapus "${transaction.title}" dari catatan keuangan?'),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Batal')),
        FilledButton(onPressed: () => Navigator.pop(context, true), child: const Text('Hapus')),
      ],
    ));
    if (confirmed != true || transaction.id == null) return;
    try {
      await TransactionRepository.instance.delete(transaction.id!);
      await refresh();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Gagal menghapus: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomePage(transactions: transactions, onAdd: openForm,
        onSeeAll: () => setState(() => tab = 1), onEdit: openForm),
      TransactionsPage(transactions: transactions, onEdit: openForm, onDelete: deleteTransaction),
      AnalyticsPage(transactions: transactions),
      const ProfilePage(),
    ];
    return Scaffold(
      appBar: AppBar(
        title: const Text('Money Tracker', style: TextStyle(fontWeight: FontWeight.w800)),
        leading: const Icon(Icons.menu),
        actions: [IconButton(onPressed: () => setState(() => tab = 3),
          tooltip: 'Profil', icon: const Icon(Icons.person_outline))],
      ),
      body: loading ? const Center(child: CircularProgressIndicator()) : pages[tab],
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: FloatingActionButton(
        onPressed: () => openForm(),
        backgroundColor: const Color(0xFF076AF2), foregroundColor: Colors.white,
        shape: const CircleBorder(), child: const Icon(Icons.add, size: 31),
      ),
      bottomNavigationBar: BottomAppBar(
        color: Colors.white,
        shape: const CircularNotchedRectangle(), notchMargin: 7,
        height: 70,
        padding: EdgeInsets.zero,
        child: Row(children: [
          _tabButton(0, Icons.home_outlined, Icons.home, 'Beranda'),
          _tabButton(1, Icons.list_alt_outlined, Icons.list_alt, 'Transaksi'),
          const SizedBox(width: 58),
          _tabButton(2, Icons.bar_chart_outlined, Icons.bar_chart, 'Analitik'),
          _tabButton(3, Icons.person_outline, Icons.person, 'Profil'),
        ]),
      ),
    );
  }

  Widget _tabButton(int index, IconData outline, IconData active, String label) {
    final selected = tab == index;
    return Expanded(child: InkWell(
      onTap: () => setState(() => tab = index),
      child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        Icon(selected ? active : outline,
          color: selected ? const Color(0xFF0963DD) : const Color(0xFF5B6985)),
        Text(label, style: TextStyle(fontSize: 10,
          color: selected ? const Color(0xFF0963DD) : const Color(0xFF5B6985),
          fontWeight: selected ? FontWeight.bold : FontWeight.normal)),
      ]),
    ));
  }
}
