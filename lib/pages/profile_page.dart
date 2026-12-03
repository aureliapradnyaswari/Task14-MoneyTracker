import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.fromLTRB(16, 20, 16, 110), children: [
    Container(padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(color: const Color(0xFFDCEBFF), borderRadius: BorderRadius.circular(22)),
      child: const Row(children: [
        CircleAvatar(radius: 36, backgroundColor: Color(0xFF0E63DC),
          child: Icon(Icons.person, size: 45, color: Colors.white)),
        SizedBox(width: 18),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Pengguna Money Tracker', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800)),
          SizedBox(height: 4), Text('Aplikasi keuangan pribadi', style: TextStyle(fontSize: 12)),
        ])),
      ]),
    ),
    const SizedBox(height: 18),
    _row(Icons.category_outlined, 'Kategori Transaksi', 'Kategori tersedia pada form transaksi'),
    _row(Icons.settings_outlined, 'Pengaturan', 'Tema mengikuti desain aplikasi'),
    _row(Icons.storage_outlined, 'Penyimpanan Lokal', 'Data tersimpan pada SQLite di perangkat'),
    _row(Icons.info_outline, 'Tentang Aplikasi', 'Money Tracker — Praktikum Flutter'),
    const SizedBox(height: 18),
    const Center(child: Text('Money Tracker • Versi Praktikum 1.0',
      style: TextStyle(color: Color(0xFF64748B)))),
  ]);

  Widget _row(IconData icon, String title, String subtitle) => Card(
    elevation: 0, color: Colors.white,
    child: ListTile(leading: Icon(icon, color: const Color(0xFF1565E8)),
      title: Text(title), subtitle: Text(subtitle),
      trailing: const Icon(Icons.chevron_right)),
  );
}
