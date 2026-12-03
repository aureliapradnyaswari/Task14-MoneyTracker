import 'package:flutter/material.dart';
import '../models/transaction.dart';
import '../utils/formatters.dart';

class TransactionTile extends StatelessWidget {
  final MoneyTransaction transaction;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;
  const TransactionTile({super.key, required this.transaction, this.onEdit, this.onDelete});

  @override
  Widget build(BuildContext context) {
    final income = transaction.type == 'income';
    final color = income ? const Color(0xFF078C48) : const Color(0xFFE53945);
    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 8),
      color: Colors.white,
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
        leading: CircleAvatar(
          radius: 23, backgroundColor: color.withValues(alpha: 0.10),
          child: Icon(categoryIcon(transaction.category), color: color),
        ),
        title: Text(transaction.title, maxLines: 1, overflow: TextOverflow.ellipsis,
          style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
        subtitle: Text('${transaction.category} • ${tanggal(transaction.date)}',
          style: const TextStyle(fontSize: 11)),
        trailing: Row(mainAxisSize: MainAxisSize.min, children: [
          ConstrainedBox(constraints: const BoxConstraints(maxWidth: 120),
            child: FittedBox(fit: BoxFit.scaleDown, alignment: Alignment.centerRight,
              child: Text('${income ? '+' : '-'} ${rupiah(transaction.amount)}',
                style: TextStyle(fontWeight: FontWeight.w800, color: color, fontSize: 13)))),
          if (onEdit != null || onDelete != null)
            PopupMenuButton<String>(
              onSelected: (v) { if (v == 'edit') { onEdit?.call(); } else { onDelete?.call(); } },
              itemBuilder: (context) => [
                if (onEdit != null) const PopupMenuItem(value: 'edit', child: Text('Edit')),
                if (onDelete != null) const PopupMenuItem(value: 'delete', child: Text('Hapus')),
              ],
            ),
        ]),
      ),
    );
  }
}
