import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../main.dart';
import 'colors.dart';

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final store = PosStore.instance;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Riwayat Transaksi',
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
        listenable: store,
        builder: (context, _) {
          if (store.transactions.isEmpty) {
            return const Center(
              child: Text(
                'Belum ada riwayat transaksi.',
                style: TextStyle(color: Colors.grey),
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 88),
            itemCount: store.transactions.length,
            itemBuilder: (context, index) {
              final trx = store.transactions[index];
              final isDraft = trx.status == 'Draft';

              return Card(
                margin: const EdgeInsets.only(bottom: 10),
                child: ListTile(
                  leading: Icon(
                    isDraft ? Icons.save_as : Icons.check_circle,
                    color: isDraft ? Colors.orange : Colors.teal,
                  ),
                  title: Text('${trx.id} • ${trx.status}'),
                  subtitle: Text(
                    '${trx.items.length} jenis produk • Diskon ${formatRupiah(trx.discount)}',
                  ),
                  trailing: Text(
                    formatRupiah(trx.total),
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}