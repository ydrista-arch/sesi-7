import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/material.dart';
import 'colors.dart';
import '../main.dart';

//** ------------------------------------------------------------------------ */
//** Instruksi Sesi 6 Poin 5:                                                 */
//**        Buat halaman pages/cart yang mereplikasi layout keranjang belanja */
//**        menampilakn daftar pesanan, tombol +/-, serta panel total tagihan */
//** -------------------------------------------------------------------------*/

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  //** Menampilkan dialog untuk mengedit catatan khusus item di keranjang */
  Future<void> _showNoteDialog(BuildContext context, CartItem item) async {
    final controller = TextEditingController(text: item.note);

    await showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text('Catatan Khusus - ${item.product.name}'),
          content: TextField(
            controller: controller,
            maxLines: 2,
            decoration: const InputDecoration(
              hintText: 'Contoh: Bungkus bubble wrap tambahan',
              border: OutlineInputBorder(),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Batal'),
            ),
            FilledButton(
              onPressed: () {
                PosStore.instance.updateNote(item.product.id, controller.text);
                Navigator.pop(dialogContext);
              },
              child: const Text('Simpan'),
            ),
          ],
        );
      },
    );
  }

   Future<void> _showDiscountDialog(BuildContext context) async {
    final store = PosStore.instance;
    bool isPercent = store.discountIsPercent;
    final controller = TextEditingController(
      text: store.discountInput > 0
          ? (isPercent
              ? store.discountInput.toStringAsFixed(0)
              : store.discountInput.toStringAsFixed(0))
          : '',
    );

    await showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text('Tentukan Nilai Diskon'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SegmentedButton<bool>(
                    segments: const [
                      ButtonSegment<bool>(
                        value: false,
                        label: Text('Nominal (Rp)'),
                      ),
                      ButtonSegment<bool>(
                        value: true,
                        label: Text('Persen (%)'),
                      ),
                    ],
                    selected: {isPercent},
                    onSelectionChanged: (selection) {
                      setDialogState(() {
                        isPercent = selection.first;
                      });
                    },
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: controller,
                    keyboardType: TextInputType.number,
                    autofocus: true,
                    decoration: InputDecoration(
                      labelText: isPercent
                          ? 'Persentase Diskon (0 - 100%)'
                          : 'Nominal Diskon (Rp)',
                      prefixText: isPercent ? null : 'Rp ',
                      suffixText: isPercent ? '%' : null,
                      border: const OutlineInputBorder(),
                    ),
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(dialogContext),
                  child: const Text('Batal'),
                ),
                FilledButton(
                  onPressed: () {
                    final parsed = double.tryParse(
                          controller.text.replaceAll(',', '.'),
                        ) ??
                        0;
                    store.setDiscount(
                      isPercent: isPercent,
                      value: isPercent ? parsed.clamp(0, 100).toDouble() : parsed,
                    );
                    Navigator.pop(dialogContext);
                  },
                  child: const Text('Terapkan'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  //** Menampilkan dialog untuk proses checkout dan pembayaran */
  Future<void> _showCheckoutDialog(BuildContext context) async {
    final store = PosStore.instance;
    final totalBayar = store.estimatedTotal;
    final uangController = TextEditingController(text: totalBayar.toString());

    await showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            final uangDiterima = int.tryParse(
                  uangController.text.replaceAll(RegExp(r'[^0-9]'), ''),
                ) ??
                0;
            final selisih = uangDiterima - totalBayar;
            final kembalian = selisih >= 0 ? selisih : 0;
            final kurangBayar = selisih < 0 ? selisih.abs() : 0;

            return AlertDialog(
              title: const Text('Total Bayar'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Jumlah yang harus dibayar:'),
                  const SizedBox(height: 4),
                  Text(
                    formatRupiah(totalBayar),
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.teal,
                    ),
                  ),
                  const SizedBox(height: 14),
                  TextField(
                    controller: uangController,
                    keyboardType: TextInputType.number,
                    onChanged: (_) => setDialogState(() {}),
                    decoration: const InputDecoration(
                      labelText: 'Uang Diterima (Rp)',
                      prefixText: 'Rp ',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Kembalian:',
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                      Text(
                        formatRupiah(kembalian),
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                        ),
                      ),
                    ],
                  ),
                  if (kurangBayar > 0) ...[
                    const SizedBox(height: 4),
                    Text(
                      'Kurang bayar: ${formatRupiah(kurangBayar)}',
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.red,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(dialogContext),
                  child: const Text('Kembali'),
                ),
                FilledButton(
                  onPressed: uangDiterima >= totalBayar
                      ? () {
                          store.saveTransaction('Selesai');
                          Navigator.pop(dialogContext);
                          Navigator.pop(context);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                'Transaksi selesai • Kembalian: ${formatRupiah(kembalian)}',
                              ),
                            ),
                          );
                        }
                      : null,
                  child: const Text('Lanjutkan'),
                ),
              ],
            );
          },
        );
      },
    );
  } 

  @override
  Widget build(BuildContext context) {
    final store = PosStore.instance;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Daftar Pesanan',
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
          final items = store.cartItems;

          if (items.isEmpty) {
            return const Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.remove_shopping_cart, size: 64, color: Colors.grey),
                  SizedBox(height: 12),
                  Text(
                    'Keranjang belanja masih kosong',
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                ],
              ),
            );
          }

          return Column(
            children: [
              //** Daftar Item Pesanan */
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(12),
                  itemCount: items.length,
                  itemBuilder: (context, index) {
                    final item = items[index];
                    return Card(
                      margin: const EdgeInsets.only(bottom: 10),
                      child: Padding(
                        padding: const EdgeInsets.all(10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(8),
                                  child: Image.network(
                                    item.product.image,
                                    width: 64,
                                    height: 64,
                                    fit: BoxFit.cover,
                                    errorBuilder: (_, _, _) => Container(
                                      width: 64,
                                      height: 64,
                                      color: Colors.teal.shade50,
                                      child: const Icon(
                                        Icons.medication,
                                        color: Colors.teal,
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        item.product.name,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 15,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        'Harga satuan: ${formatRupiah(item.product.price)}',
                                        style: const TextStyle(
                                          color: Colors.grey,
                                          fontSize: 13,
                                        ),
                                      ),
                                      if (item.note.isNotEmpty) ...[
                                        const SizedBox(height: 4),
                                        Text(
                                          'Catatan: ${item.note}',
                                          style: const TextStyle(
                                            fontSize: 12,
                                            fontStyle: FontStyle.italic,
                                            color: Colors.teal,
                                          ),
                                        ),
                                      ],
                                    ],
                                  ),
                                ),
                                IconButton(
                                  tooltip: 'Hapus item',
                                  icon: const Icon(
                                    Icons.delete_outline,
                                    color: Colors.red,
                                  ),
                                  onPressed: () =>
                                      store.removeItem(item.product.id),
                                ),
                              ],
                            ),
                            const Divider(height: 16),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                TextButton.icon(
                                  onPressed: () => _showNoteDialog(context, item),
                                  icon: const Icon(Icons.edit_note, size: 18),
                                  label: Text(
                                    item.note.isEmpty
                                        ? 'Catatan Khusus'
                                        : 'Ubah Catatan',
                                  ),
                                ),
                                Row(
                                  children: [
                                    IconButton.filledTonal(
                                      visualDensity: VisualDensity.compact,
                                      onPressed: () =>
                                          store.decrementProduct(item.product.id),
                                      icon: const Icon(Icons.remove, size: 18),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 10,
                                      ),
                                      child: Text(
                                        '${item.quantity}',
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 15,
                                        ),
                                      ),
                                    ),
                                    IconButton.filled(
                                      visualDensity: VisualDensity.compact,
                                      onPressed: () =>
                                          store.addProduct(item.product),
                                      icon: const Icon(Icons.add, size: 18),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),

              //** Detail Transaksi & Tombol Aksi Bawah */
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surfaceContainerLow,
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(16),
                  ),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 8,
                      offset: Offset(0, -2),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _SummaryRow(
                      label: 'Jumlah Pesanan',
                      value: '${store.totalItemCount} item',
                    ),
                    const SizedBox(height: 6),
                    _SummaryRow(
                      label: 'Subtotal',
                      value: formatRupiah(store.subtotal),
                    ),
                    const SizedBox(height: 6),
                    _SummaryRow(
                      label: 'Pajak (PPN 11%)',
                      value: formatRupiah(store.tax),
                    ),
                    const SizedBox(height: 6),
                    InkWell(
                      onTap: () => _showDiscountDialog(context),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Row(
                              children: [
                                Text(
                                  'Diskon',
                                  style: TextStyle(
                                    decoration: TextDecoration.underline,
                                    color: Colors.teal,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                SizedBox(width: 4),
                                Icon(Icons.edit, size: 14, color: Colors.teal),
                              ],
                            ),
                            Text(
                              '- ${formatRupiah(store.discount)}',
                              style: const TextStyle(
                                color: Colors.teal,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const Divider(height: 16),
                    _SummaryRow(
                      label: 'Estimasi Tagihan',
                      value: formatRupiah(store.estimatedTotal),
                      isBold: true,
                    ),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () {
                              store.saveTransaction('Draft');
                              Navigator.pop(context);
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Pesanan disimpan ke Draft'),
                                ),
                              );
                            },
                            child: const Text('Draft'),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () => store.clearCart(),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: Colors.red,
                            ),
                            child: const Text('Hapus'),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          flex: 2,
                          child: FilledButton(
                            onPressed: () => _showCheckoutDialog(context),
                            child: const Text('Lanjutkan'),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isBold;

  const _SummaryRow({
    required this.label,
    required this.value,
    this.isBold = false,
  });

  @override
  Widget build(BuildContext context) {
    final style = TextStyle(
      fontSize: isBold ? 16 : 14,
      fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
    );
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: style),
        Text(value, style: style),
      ],
    );
  }
}