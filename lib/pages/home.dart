import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'colors.dart';
import '../main.dart';

class HomePage extends StatelessWidget {
  final String userEmail;
  final ValueChanged<int> onSelectTab;

  const HomePage({
    super.key,
    required this.userEmail,
    required this.onSelectTab,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Home',
          textAlign: TextAlign.left,
          style: GoogleFonts.poppins( 
              color: AppColors.blueColor,
              fontWeight: FontWeight.w600,
              fontSize: 14,
            ),         
          ),
        centerTitle: false,
      ),

      body: ListenableBuilder(
        listenable: PosStore.instance,
        builder: (context, _) {
          final store = PosStore.instance;
          final completedCount =
              store.transactions.where((t) => t.status == 'Selesai').length;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Card(
                  color: Colors.teal.shade50,
                  child: Padding(
                    padding: const EdgeInsets.all(18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Hi, $userEmail',
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Colors.teal,
                          ),
                        ),
                        const SizedBox(height: 6),
                        const Text(
                          'Selamat datang di sistem kasir produk obat-obatan herbal.',
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: _StatCard(
                        title: 'Item Keranjang',
                        value: '${store.totalItemCount}',
                        icon: Icons.shopping_basket,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _StatCard(
                        title: 'Transaksi Selesai',
                        value: '$completedCount',
                        icon: Icons.receipt_long,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                const Text(
                  'Akses Cepat Halaman',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Card(
                  child: ListTile(
                    leading: const Icon(Icons.grid_view, color: Colors.teal),
                    title: const Text('Buka Katalog Obat Herbal'),
                    subtitle: const Text('6 produk siap dipilih ke keranjang'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => onSelectTab(1),
                  ),
                ),
                Card(
                  child: ListTile(
                    leading: const Icon(Icons.history, color: Colors.teal),
                    title: const Text('Lihat Riwayat Transaksi'),
                    subtitle: const Text('Cek transaksi selesai maupun draft'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => onSelectTab(2),
                  ),
                ),
                Card(
                  child: ListTile(
                    leading: const Icon(Icons.person, color: Colors.teal),
                    title: const Text('Lihat Profil Kasir'),
                    subtitle: Text(userEmail),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => onSelectTab(3),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;

  const _StatCard({
    required this.title,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: Colors.teal),
            const SizedBox(height: 8),
            Text(
              value,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            Text(
              title,
              style: const TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}