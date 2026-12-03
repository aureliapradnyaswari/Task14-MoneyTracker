import 'package:flutter/material.dart';
import '../data/transaction_repository.dart';
import '../models/transaction.dart';
import '../utils/formatters.dart';

class TransactionFormPage extends StatefulWidget {
  final MoneyTransaction? transaction;
  const TransactionFormPage({super.key, this.transaction});

  @override
  State<TransactionFormPage> createState() => _TransactionFormPageState();
}

class _TransactionFormPageState extends State<TransactionFormPage> {
  final formKey = GlobalKey<FormState>();
  final titleController = TextEditingController();
  final amountController = TextEditingController();
  final noteController = TextEditingController();
  String type = 'income';
  String category = incomeCategories.first;
  DateTime date = DateTime.now();
  bool saving = false;

  @override
  void initState() {
    super.initState();
    final item = widget.transaction;
    if (item != null) {
      titleController.text = item.title;
      amountController.text = item.amount.toStringAsFixed(0);
      noteController.text = item.note;
      type = item.type;
      category = item.category;
      date = item.date;
    }
  }

  @override
  void dispose() {
    titleController.dispose();
    amountController.dispose();
    noteController.dispose();
    super.dispose();
  }

  Future<void> pickDate() async {
    final picked = await showDatePicker(
      context: context, initialDate: date, firstDate: DateTime(2020), lastDate: DateTime(2100));
    if (picked != null && mounted) setState(() => date = picked);
  }

  Future<void> save() async {
    if (!formKey.currentState!.validate()) return;
    setState(() => saving = true);
    try {
      await TransactionRepository.instance.save(MoneyTransaction(
        id: widget.transaction?.id,
        title: titleController.text.trim(), type: type,
        category: category, amount: double.parse(amountController.text.trim()),
        date: date, note: noteController.text.trim(),
      ));
      if (mounted) Navigator.pop(context, true);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Gagal menyimpan transaksi: $e')));
      setState(() => saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final categories = type == 'income' ? incomeCategories : expenseCategories;
    return Scaffold(
      appBar: AppBar(title: Text(widget.transaction == null ? 'Tambah Transaksi' : 'Edit Transaksi')),
      body: Form(key: formKey, child: ListView(padding: const EdgeInsets.all(18), children: [
        const Text('Jenis Transaksi', style: TextStyle(fontWeight: FontWeight.w700)),
        const SizedBox(height: 10),
        Row(children: [
          Expanded(child: _typeButton('income', 'Pemasukan', Icons.arrow_upward, const Color(0xFF04A854))),
          const SizedBox(width: 10),
          Expanded(child: _typeButton('expense', 'Pengeluaran', Icons.arrow_downward, const Color(0xFFE53945))),
        ]),
        const SizedBox(height: 18),
        TextFormField(controller: titleController,
          decoration: const InputDecoration(labelText: 'Nama Transaksi *', prefixIcon: Icon(Icons.edit_outlined)),
          validator: (s) => s == null || s.trim().isEmpty ? 'Nama transaksi wajib diisi' : null),
        const SizedBox(height: 14),
        DropdownButtonFormField<String>(
          value: categories.contains(category) ? category : categories.first,
          isExpanded: true,
          decoration: const InputDecoration(labelText: 'Kategori *', prefixIcon: Icon(Icons.category_outlined)),
          items: categories.map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(),
          onChanged: (s) { if (s != null) setState(() => category = s); },
        ),
        const SizedBox(height: 14),
        TextFormField(
          controller: amountController,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: const InputDecoration(labelText: 'Nominal (Rp) *', prefixIcon: Icon(Icons.payments_outlined), hintText: 'Contoh: 25000'),
          validator: (s) {
            final n = double.tryParse(s?.trim() ?? '');
            return n == null || !n.isFinite || n <= 0 ? 'Isi nominal angka positif' : null;
          },
        ),
        const SizedBox(height: 14),
        InkWell(onTap: pickDate, child: InputDecorator(
          decoration: const InputDecoration(labelText: 'Tanggal *', prefixIcon: Icon(Icons.calendar_month_outlined)),
          child: Text(tanggal(date)),
        )),
        const SizedBox(height: 14),
        TextFormField(controller: noteController, maxLines: 3,
          decoration: const InputDecoration(labelText: 'Catatan (opsional)', prefixIcon: Icon(Icons.notes_outlined))),
        const SizedBox(height: 24),
        FilledButton.icon(onPressed: saving ? null : save,
          icon: const Icon(Icons.save_outlined),
          label: Text(saving ? 'Menyimpan...' : 'Simpan Transaksi')),
      ])),
    );
  }

  Widget _typeButton(String choice, String label, IconData icon, Color color) {
    final selected = type == choice;
    return InkWell(
      onTap: () => setState(() {
        type = choice;
        category = (choice == 'income' ? incomeCategories : expenseCategories).first;
      }),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
        decoration: BoxDecoration(color: selected ? color : const Color(0xFFE7EDF6),
          borderRadius: BorderRadius.circular(14)),
        child: Column(children: [
          Icon(icon, color: selected ? Colors.white : const Color(0xFF344054)),
          const SizedBox(height: 4),
          Text(label, style: TextStyle(fontWeight: FontWeight.w700,
            color: selected ? Colors.white : const Color(0xFF344054))),
        ]),
      ),
    );
  }
}
