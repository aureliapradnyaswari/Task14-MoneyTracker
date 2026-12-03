import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../models/transaction.dart';
import '../utils/formatters.dart';

const palette = [Color(0xFF165FE8), Color(0xFFF04452), Color(0xFFFFA500),
  Color(0xFF18B56E), Color(0xFF9C69E8), Color(0xFF16B9DB), Color(0xFF607D8B)];

class AnalyticsPage extends StatefulWidget {
  final List<MoneyTransaction> transactions;
  const AnalyticsPage({super.key, required this.transactions});
  @override
  State<AnalyticsPage> createState() => _AnalyticsPageState();
}

class _AnalyticsPageState extends State<AnalyticsPage> {
  String period = 'month';
  DateTime month = DateTime(DateTime.now().year, DateTime.now().month);

  @override
  Widget build(BuildContext context) {
    final visible = widget.transactions.where((t) {
      if (period == 'all') return true;
      if (period == 'year') return t.date.year == month.year;
      return t.date.year == month.year && t.date.month == month.month;
    }).toList();
    final income = totalOf(visible, 'income');
    final expense = totalOf(visible, 'expense');
    final groups = <String, double>{};
    for (final t in visible.where((t) => t.type == 'expense')) {
      groups.update(t.category, (n) => n + t.amount, ifAbsent: () => t.amount);
    }
    final ordered = groups.entries.toList()..sort((a, b) => b.value.compareTo(a.value));
    return ListView(padding: const EdgeInsets.fromLTRB(16, 18, 16, 110), children: [
      const Text('Analitik Keuangan', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
      const SizedBox(height: 12),
      Row(children: [
        _period('month', 'Bulan'), const SizedBox(width: 7),
        _period('year', 'Tahun'), const SizedBox(width: 7),
        _period('all', 'Semua'),
      ]),
      if (period != 'all') Padding(
        padding: const EdgeInsets.symmetric(vertical: 18),
        child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          IconButton(onPressed: () => setState(() => month = DateTime(month.year, month.month - (period == 'year' ? 12 : 1))),
            icon: const Icon(Icons.chevron_left)),
          Text(period == 'year' ? '${month.year}' : '${month.month}/${month.year}',
            style: const TextStyle(fontWeight: FontWeight.w700)),
          IconButton(onPressed: () => setState(() => month = DateTime(month.year, month.month + (period == 'year' ? 12 : 1))),
            icon: const Icon(Icons.chevron_right)),
        ])),
      const SizedBox(height: 10),
      Card(color: Colors.white, elevation: 0, child: Padding(
        padding: const EdgeInsets.all(18), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('Ringkasan Keuangan', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 17)),
          const SizedBox(height: 16),
          _summaryRow('Pemasukan', income, const Color(0xFF078C48), Icons.arrow_upward),
          _summaryRow('Pengeluaran', expense, const Color(0xFFE53945), Icons.arrow_downward),
          const Divider(height: 24),
          _summaryRow('Saldo', income - expense, const Color(0xFF1768E9), Icons.account_balance_wallet),
        ]),
      )),
      const SizedBox(height: 16),
      Card(color: Colors.white, elevation: 0, child: Padding(
        padding: const EdgeInsets.all(18), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('Pengeluaran per Kategori', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 17)),
          const SizedBox(height: 18),
          if (expense <= 0) const Padding(padding: EdgeInsets.all(28),
            child: Center(child: Text('Belum ada pengeluaran pada periode ini.')))
          else ...[
            Center(child: SizedBox(width: 190, height: 190,
              child: CustomPaint(painter: _DonutPainter(ordered.map((e) => e.value).toList()),
                child: Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
                  const Text('Total'),
                  FittedBox(child: Text(rupiah(expense), style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800))),
                ]))))),
            const SizedBox(height: 18),
            ...ordered.asMap().entries.map((e) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 5),
              child: Row(children: [
                CircleAvatar(radius: 5, backgroundColor: palette[e.key % palette.length]),
                const SizedBox(width: 8),
                Expanded(child: Text(e.value.key)),
                Text('${(e.value.value / expense * 100).toStringAsFixed(0)}%',
                  style: const TextStyle(fontWeight: FontWeight.w700)),
                const SizedBox(width: 8),
                Text(rupiah(e.value.value), style: const TextStyle(fontSize: 12)),
              ]),
            )),
          ]
        ]),
      )),
    ]);
  }

  Widget _period(String value, String label) => Expanded(child: ChoiceChip(
    label: SizedBox(width: double.infinity, child: Text(label, textAlign: TextAlign.center)),
    selected: period == value,
    onSelected: (_) => setState(() => period = value),
  ));

  Widget _summaryRow(String label, double number, Color color, IconData icon) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 7),
    child: Row(children: [Icon(icon, color: color, size: 22), const SizedBox(width: 8),
      Expanded(child: Text(label)),
      FittedBox(child: Text(rupiah(number), style: TextStyle(color: color, fontWeight: FontWeight.w800)))]),
  );
}

class _DonutPainter extends CustomPainter {
  final List<double> values;
  _DonutPainter(this.values);
  @override
  void paint(Canvas canvas, Size size) {
    final total = values.fold<double>(0, (a, b) => a + b);
    if (total <= 0) return;
    final bounds = Rect.fromLTWH(10, 10, size.width - 20, size.height - 20);
    final paint = Paint()..style = PaintingStyle.stroke..strokeWidth = 30;
    var start = -math.pi / 2;
    for (var i = 0; i < values.length; i++) {
      final sweep = values[i] / total * 2 * math.pi;
      paint.color = palette[i % palette.length];
      canvas.drawArc(bounds, start, sweep, false, paint);
      start += sweep;
    }
  }
  @override
  bool shouldRepaint(covariant _DonutPainter oldDelegate) =>
      !identical(values, oldDelegate.values);
}
