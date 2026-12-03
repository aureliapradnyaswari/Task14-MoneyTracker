import 'package:flutter/material.dart';
import '../utils/formatters.dart';

class SummaryCard extends StatelessWidget {
  final String title;
  final double amount;
  final bool income;
  const SummaryCard({super.key, required this.title, required this.amount, required this.income});

  @override
  Widget build(BuildContext context) {
    final color = income ? const Color(0xFF078C48) : const Color(0xFFE53945);
    final bg = income ? const Color(0xFFE4F9EB) : const Color(0xFFFFE9EC);
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(18)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [Icon(income ? Icons.arrow_downward : Icons.arrow_upward, color: color, size: 21),
          const SizedBox(width: 5), Expanded(child: Text(title, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)))]),
        const SizedBox(height: 8),
        FittedBox(fit: BoxFit.scaleDown, alignment: Alignment.centerLeft,
          child: Text(rupiah(amount), style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: color))),
      ]),
    );
  }
}
