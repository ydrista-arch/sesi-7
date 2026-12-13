
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'colors.dart';
import '../providers/cart_provider.dart';

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final transactions = context.watch<CartProvider>().transactions;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          'Riwayat Transaksi',
          style: GoogleFonts.poppins(
              color: AppColors.blueColor,
              fontWeight: FontWeight.w600,                 
              fontSize: 14,               
          ),
        ),        
        backgroundColor: Colors.white,
      ),
      body: transactions.isEmpty
          ? const Center(
              child: Text(
                'Belum ada transaksi tersimpan.',
                style: TextStyle(color: Colors.grey),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: transactions.length,
              itemBuilder: (context, index) {
                final trx = transactions[index];
                final isDraft = trx.status == 'Draft';
                return Card(
                  color: Colors.white,
                  margin: const EdgeInsets.only(bottom: 10),
                  child: ListTile(
                    leading: Icon(
                      isDraft ? Icons.save_as : Icons.check_circle,
                      color: isDraft ? Colors.orange : Colors.green,
                    ),
                    title: Text(
                      '${trx.id} • ${trx.status}',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(
                      '${trx.items.length} jenis barang • Diskon ${formatRupiah(trx.discount)}',
                    ),
                    trailing: Text(
                      formatRupiah(trx.total),
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}