import 'package:flutter/material.dart';
import '../models/cart_item.dart';

//**---------------------------------------------------------------------------------------------- */
//** Sesi 7 - Instruksi 2                                                                          */
//** Buat folder baru bernama providers di dalam direktori lib/, lalu buat file cart_provider.dart */
//** yang menerapkan ChangeNotifier beserta fungsi addToCart dan getter totalPrice.                */
//**---------------------------------------------------------------------------------------------- */

class CartProvider extends ChangeNotifier {
  //** Private state: Daftar item di dalam keranjang kasir */
  final List<HerbalProduct> _products = const [
    HerbalProduct(
      id: '1',
      sku: 'SKU-MAD-001',
      name: 'Madu Hutan Murni 500ml',
      category: 'Madu & Cairan',
      price: 85000,
      image: 'https://images.unsplash.com/photo-1587049352846-4a222e784d38?auto=format&fit=crop&w=500&q=80',
    ),
    HerbalProduct(
      id: '2',
      sku: 'SKU-JAH-002',
      name: 'Ekstrak Jahe Merah Hangat',
      category: 'Kapsul & Ekstrak',
      price: 35000,
      image: 'https://images.unsplash.com/photo-1615485290382-441e4d049cb5?auto=format&fit=crop&w=500&q=80',
    ),
    HerbalProduct(
      id: '3',
      sku: 'SKU-TMW-003',
      name: 'Kapsul Temulawak Organik',
      category: 'Kapsul & Ekstrak',
      price: 55000,
      image: 'https://images.unsplash.com/photo-1584308666744-24d5c474f2ae?auto=format&fit=crop&w=500&q=80',
    ),
    HerbalProduct(
      id: '4',
      sku: 'SKU-ZTN-004',
      name: 'Minyak Zaitun Extra Virgin',
      category: 'Teh & Minyak',
      price: 68000,
      image: 'https://images.unsplash.com/photo-1474979266404-7eaacbcd87c5?auto=format&fit=crop&w=500&q=80',
    ),
    HerbalProduct(
      id: '5',
      sku: 'SKU-TEH-005',
      name: 'Teh Hijau Daun Celup',
      category: 'Teh & Minyak',
      price: 28000,
      image: 'https://images.unsplash.com/photo-1556679343-c7306c1976bc?auto=format&fit=crop&w=500&q=80',
    ),
    HerbalProduct(
      id: '6',
      sku: 'SKU-HBS-006',
      name: 'Habbatussauda Oil 60 Kapsul',
      category: 'Kapsul & Ekstrak',
      price: 75000,
      image: 'https://images.unsplash.com/photo-1512069772995-ec65ed45afd6?auto=format&fit=crop&w=500&q=80',
    ),
    HerbalProduct(
      id: '7',
      sku: 'SKU-KNY-007',
      name: 'Kunyit Asam Cair Alami',
      category: 'Madu & Cairan',
      price: 24000,
      image: 'https://images.unsplash.com/photo-1615485500704-8e990f9900f7?auto=format&fit=crop&w=500&q=80',
    ),
    HerbalProduct(
      id: '8',
      sku: 'SKU-KLR-008',
      name: 'Ekstrak Daun Kelor Kapsul',
      category: 'Kapsul & Ekstrak',
      price: 49000,
      image: 'https://images.unsplash.com/photo-1559757148-5c350d0d3c56?auto=format&fit=crop&w=500&q=80',
    ),
    HerbalProduct(
      id: '9',
      sku: 'SKU-PRP-009',
      name: 'Propolis Trigona Tetes 15ml',
      category: 'Madu & Cairan',
      price: 95000,
      image: 'https://images.unsplash.com/photo-1607619056574-7b8d3ee536b2?auto=format&fit=crop&w=500&q=80',
    ),
    HerbalProduct(
      id: '10',
      sku: 'SKU-SRO-010',
      name: 'Teh Rosella Kering Seduh',
      category: 'Teh & Minyak',
      price: 32000,
      image: 'https://images.unsplash.com/photo-1597318181409-cf64d0b5d8a2?auto=format&fit=crop&w=500&q=80',
    ),
    HerbalProduct(
      id: '11',
      sku: 'SKU-KMC-011',
      name: 'Kapsul Kumis Kucing Herbal',
      category: 'Kapsul & Ekstrak',
      price: 46000,
      image: 'https://images.unsplash.com/photo-1576091160550-2173dba999ef?auto=format&fit=crop&w=500&q=80',
    ),
    HerbalProduct(
      id: '12',
      sku: 'SKU-MNY-012',
      name: 'Minyak Kayu Putih Asli 120ml',
      category: 'Teh & Minyak',
      price: 38000,
      image: 'https://images.unsplash.com/photo-1608571423902-eed4a5ad8108?auto=format&fit=crop&w=500&q=80',
    ),
    HerbalProduct(
      id: '13',
      sku: 'SKU-SMN-013',
      name: 'Sari Mengkudu Murni 500ml',
      category: 'Madu & Cairan',
      price: 62000,
      image: 'https://images.unsplash.com/photo-1620916566398-39f1143ab7be?auto=format&fit=crop&w=500&q=80',
    ),
    HerbalProduct(
      id: '14',
      sku: 'SKU-BWP-014',
      name: 'Bawang Putih Tunggal Kapsul',
      category: 'Kapsul & Ekstrak',
      price: 52000,
      image: 'https://images.unsplash.com/photo-1587049352846-4a222e784d38?auto=format&fit=crop&w=500&q=80',
    ),
    HerbalProduct(
      id: '15',
      sku: 'SKU-THJ-015',
      name: 'Teh Jati Cina Daun Herbal',
      category: 'Teh & Minyak',
      price: 27000,
      image: 'https://images.unsplash.com/photo-1556679343-c7306c1976bc?auto=format&fit=crop&w=500&q=80',
    ),
    HerbalProduct(
      id: '16',
      sku: 'SKU-MDF-016',
      name: 'Madu Klanceng Murni 250ml',
      category: 'Madu & Cairan',
      price: 78000,
      image: 'https://images.unsplash.com/photo-1587049352846-4a222e784d38?auto=format&fit=crop&w=500&q=80',
    ),
    HerbalProduct(
      id: '17',
      sku: 'SKU-SML-017',
      name: 'Ekstrak Sambiloto Kapsul',
      category: 'Kapsul & Ekstrak',
      price: 44000,
      image: 'https://images.unsplash.com/photo-1584308666744-24d5c474f2ae?auto=format&fit=crop&w=500&q=80',
    ),
    HerbalProduct(
      id: '18',
      sku: 'SKU-MJK-018',
      name: 'Minyak Kemiri Rambut Alami',
      category: 'Teh & Minyak',
      price: 41000,
      image: 'https://images.unsplash.com/photo-1474979266404-7eaacbcd87c5?auto=format&fit=crop&w=500&q=80',
    ),
    HerbalProduct(
      id: '19',
      sku: 'SKU-SRK-019',
      name: 'Sirup Kencur Hangat Herbal',
      category: 'Madu & Cairan',
      price: 29000,
      image: 'https://images.unsplash.com/photo-1615485290382-441e4d049cb5?auto=format&fit=crop&w=500&q=80',
    ),
    HerbalProduct(
      id: '20',
      sku: 'SKU-PGN-020',
      name: 'Kapsul Pegagan Daya Ingat',
      category: 'Kapsul & Ekstrak',
      price: 58000,
      image: 'https://images.unsplash.com/photo-1512069772995-ec65ed45afd6?auto=format&fit=crop&w=500&q=80',
    ),
  ];

  final Map<String, CartItem> _items = {};
  final List<TransactionRecord> _transactions = [];

  bool _discountIsPercent = false;
  double _discountInput = 0;
  static const double _taxRate = 0.11;

  //** Getter untuk membaca data dari luar */
  List<HerbalProduct> get products => _products;
  List<CartItem> get cartItems => _items.values.toList();
  List<TransactionRecord> get transactions => List.unmodifiable(_transactions);

  bool get discountIsPercent => _discountIsPercent;
  double get discountInput => _discountInput;

  int get totalItemCount =>
      _items.values.fold(0, (sum, item) => sum + item.quantity);


  //** Getter untuk menghitung total harga dari item di dalam keranjang */
  int get totalPrice =>
      _items.values.fold(0, (sum, item) => sum + item.subtotal);

  int get discountAmount {
    if (totalPrice == 0 || _discountInput <= 0) return 0;
    final raw = _discountIsPercent
        ? (totalPrice * (_discountInput.clamp(0, 100) / 100)).round()
        : _discountInput.round();
    return raw > totalPrice ? totalPrice : raw;
  }

  int get taxAmount {
    final taxable = (totalPrice - discountAmount).clamp(0, totalPrice);
    return (taxable * _taxRate).round();
  }

  int get totalAmount {
    final taxable = (totalPrice - discountAmount).clamp(0, totalPrice);
    return (taxable + taxAmount).clamp(0, 999999999);
  }

  int getQuantity(String productId) => _items[productId]?.quantity ?? 0;

//* Logika Tambah Produk ke Keranjang */
  void addToCart(HerbalProduct product) {
    if (_items.containsKey(product.id)) {
      _items[product.id]!.quantity += 1;
    } else {
      _items[product.id] = CartItem(product: product, quantity: 1);
    }
    notifyListeners(); //** Kirim sinyal pengumuman ke seluruh UI */
  }

  //** Logika Tambah dan Kurangi Kuantitas Item di Keranjang */
  void incrementQuantity(String id) {
    final item = _items[id];
    if (item == null) return;
    item.quantity += 1;
    notifyListeners();
  }

  void decrementQuantity(String id) {
    final item = _items[id];
    if (item == null) return;
    if (item.quantity > 1) {
      item.quantity -= 1;
    } else {
      //** Auto-remove item ketika kuantitas mencapai 0 */
      _items.remove(id);
    }
    if (_items.isEmpty) {
      _discountInput = 0;
      _discountIsPercent = false;
    }
    notifyListeners();
  }

  //** Logika Hapus Item dari Keranjang */
  void removeItem(String id) {
    _items.remove(id);
    if (_items.isEmpty) {
      _discountInput = 0;
      _discountIsPercent = false;
    }
    notifyListeners();
  }

  void updateNote(String id, String note) {
    final item = _items[id];
    if (item != null) {
      item.note = note.trim();
      notifyListeners();
    }
  }

  void setDiscount({required bool isPercent, required double value}) {
    _discountIsPercent = isPercent;
    _discountInput = value < 0 ? 0 : value;
    notifyListeners();
  }

  void clearCart() {
    _items.clear();
    _discountInput = 0;
    _discountIsPercent = false;
    notifyListeners();
  }

  void saveTransaction(String status) {
    if (_items.isEmpty) return;

    final record = TransactionRecord(
      id: 'TRX-${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}',
      dateTime: DateTime.now(),
      items: _items.values
          .map(
            (e) => CartItem(
              product: e.product,
              quantity: e.quantity,
              note: e.note,
            ),
          )
          .toList(),
      subtotal: totalPrice,
      tax: taxAmount,
      discount: discountAmount,
      total: totalAmount,
      status: status,
    );

    _transactions.insert(0, record);
    clearCart();
  }
}

String formatRupiah(int amount, {bool withCommaDash = false}) {
  final str = amount.abs().toString();
  final buffer = StringBuffer();
  for (int i = 0; i < str.length; i++) {
    if (i > 0 && (str.length - i) % 3 == 0) {
      buffer.write('.');
    }
    buffer.write(str[i]);
  }
  final sign = amount < 0 ? '-' : '';
  final suffix = withCommaDash ? ',-' : '';
  return '$sign${'Rp. '}${buffer.toString()}$suffix';
}