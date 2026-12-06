import 'package:flutter/material.dart';
import 'pages/colors.dart';
import 'pages/login.dart';

void main() {
  runApp(const AppKasirYDR());
}

class AppKasirYDR extends StatelessWidget {
  const AppKasirYDR({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'AppKasir Yosef Darma Rista - ARN181-22191',
      theme: ThemeData(
        useMaterial3: true, 
        colorSchemeSeed: AppColors.tealColor,     
        scaffoldBackgroundColor: AppColors.whiteColor,
        appBarTheme: AppBarTheme(backgroundColor: AppColors.whiteColor),
        inputDecorationTheme: InputDecorationThemeData(
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12.0)),
          ),

        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.blueColor,
            foregroundColor: AppColors.whiteColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12.0),
            ),
            padding: EdgeInsets.all(20),
          ),
        ),

        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12.0),
            ),
            padding: EdgeInsets.all(20),
          ),
        ),
      ),
//
//      routes: {
//        'home': (context) {
//          return Scaffold(body: Center(child: Text('Home')));
//        },    
//        'profil': (context) {
//          return Scaffold(body: Center(child: Text('Profil')));
//        },
//      },
//
      home: const LoginPage(),
        
    );
  }
}

//** ------------------------------------------------------------------- */
//** Instruksi Sesi 6 Poin 2: Buat sebuah model data sederhana (Product) */
//** yang berisi atribut: id, name, price, dan image.                    */
//** --------------------------------------------------------------------*/

class HerbalProduct {
  final String id;
  final String sku;
  final String name;
  final String category;
  final int price;
  final String image; 

  const HerbalProduct({
    required this.id,
    required this.sku,
    required this.name,
    required this.category,
    required this.price,
    required this.image,
  });
}

class CartItem {
  final HerbalProduct product;
  int quantity;
  String note;

  CartItem({
    required this.product,
    this.quantity = 1,
    this.note = '',
  });

  int get lineSubtotal => product.price * quantity;
}

class TransactionRecord {
  final String id;
  final DateTime dateTime;
  final List<CartItem> items;
  final int subtotal;
  final int tax;
  final int discount;
  final int total;
  final String status; // 'Selesai' atau 'Draft'

  const TransactionRecord({
    required this.id,
    required this.dateTime,
    required this.items,
    required this.subtotal,
    required this.tax,
    required this.discount,
    required this.total,
    required this.status,
  });
}

//** State Store Terpusat untuk Keranjang, Diskon, Riwayat dan Draf */

class PosStore extends ChangeNotifier {
  static final PosStore instance = PosStore._internal();
  PosStore._internal();

  final List<HerbalProduct> products = const [
    HerbalProduct(
      id: 'HBL-01',
      sku: 'SKU-MAD-001',
      name: 'Madu Hutan Murni 500ml',
      category: 'Madu & Cairan',
      price: 85000,
      image: 'https://images.unsplash.com/photo-1587049352846-4a222e784d38?auto=format&fit=crop&w=500&q=80',
    ),
    HerbalProduct(
      id: 'HBL-02',
      sku: 'SKU-JAH-002',
      name: 'Ekstrak Jahe Merah Hangat',
      category: 'Kapsul & Ekstrak',
      price: 35000,
      image: 'https://images.unsplash.com/photo-1615485290382-441e4d049cb5?auto=format&fit=crop&w=500&q=80',
    ),
    HerbalProduct(
      id: 'HBL-03',
      sku: 'SKU-TMW-003',
      name: 'Kapsul Temulawak Organik',
      category: 'Kapsul & Ekstrak',
      price: 55000,
      image: 'https://images.unsplash.com/photo-1584308666744-24d5c474f2ae?auto=format&fit=crop&w=500&q=80',
    ),
    HerbalProduct(
      id: 'HBL-04',
      sku: 'SKU-ZTN-004',
      name: 'Minyak Zaitun Extra Virgin',
      category: 'Teh & Minyak',
      price: 68000,
      image: 'https://images.unsplash.com/photo-1474979266404-7eaacbcd87c5?auto=format&fit=crop&w=500&q=80',
    ),
    HerbalProduct(
      id: 'HBL-05',
      sku: 'SKU-TEH-005',
      name: 'Teh Hijau Daun Celup',
      category: 'Teh & Minyak',
      price: 28000,
      image: 'https://images.unsplash.com/photo-1556679343-c7306c1976bc?auto=format&fit=crop&w=500&q=80',
    ),
    HerbalProduct(
      id: 'HBL-06',
      sku: 'SKU-HBS-006',
      name: 'Habbatussauda Oil 60 Kapsul',
      category: 'Kapsul & Ekstrak',
      price: 75000,
      image: 'https://images.unsplash.com/photo-1512069772995-ec65ed45afd6?auto=format&fit=crop&w=500&q=80',
    ),
  ];

  final Map<String, CartItem> _cartMap = {};
  final List<TransactionRecord> transactions = [];

//  int _discountAmount = 0;
  static const double taxRate = 0.11; // PPN 11%

  List<CartItem> get cartItems => _cartMap.values.toList();

  int get totalItemCount =>
      _cartMap.values.fold(0, (sum, item) => sum + item.quantity);

  int get subtotal =>
      _cartMap.values.fold(0, (sum, item) => sum + item.lineSubtotal);

  bool _discountIsPercent = false;
  double _discountInput = 0;

  bool get discountIsPercent => _discountIsPercent;
  double get discountInput => _discountInput;

  int get discount {
    if (subtotal == 0 || _discountInput <= 0) return 0;
    final rawDiscount = _discountIsPercent
        ? (subtotal * (_discountInput.clamp(0, 100) / 100)).round()
        : _discountInput.round();
    return rawDiscount > subtotal ? subtotal : rawDiscount;
  }

//  void setDiscount({required bool isPercent, required double value}) {
//    _discountIsPercent = isPercent;
//    _discountInput = value < 0 ? 0 : value;
//    notifyListeners();
//  }
//
//  void resetDiscount() {
//    _discountIsPercent = false;
//    _discountInput = 0;
//  }

//  int get discount {
//    if (subtotal == 0) return 0;
//    return _discountAmount > subtotal ? subtotal : _discountAmount;
//  }

  int get taxableAmount => (subtotal - discount).clamp(0, subtotal);

  int get tax => (taxableAmount * taxRate).round();

  int get estimatedTotal => (taxableAmount + tax).clamp(0, 999999999);

  int getQuantity(String productId) => _cartMap[productId]?.quantity ?? 0;

  void addProduct(HerbalProduct product) {
    if (_cartMap.containsKey(product.id)) {
      _cartMap[product.id]!.quantity += 1;
    } else {
      _cartMap[product.id] = CartItem(product: product, quantity: 1);
    }
    notifyListeners();
  }

  void decrementProduct(String productId) {
    final item = _cartMap[productId];
    if (item == null) return;
    if (item.quantity > 1) {
      item.quantity -= 1;
    } else {
      _cartMap.remove(productId);
    }
    if (_cartMap.isEmpty) {
      _discountInput = 0;
    }
    notifyListeners();
  }

  void removeItem(String productId) {
    _cartMap.remove(productId);
    if (_cartMap.isEmpty) {
      _discountInput = 0;
    }
    notifyListeners();
  }

  void updateNote(String productId, String note) {
    final item = _cartMap[productId];
    if (item != null) {
      item.note = note.trim();
      notifyListeners();
    }
  }

//  void setDiscount(int amount) {
//    _discountAmount = amount < 0 ? 0 : amount;
//    notifyListeners();
//  }

  void setDiscount({required bool isPercent, required double value}) {
    _discountIsPercent = isPercent;
    _discountInput = value < 0 ? 0 : value;
    notifyListeners();
  }

  void resetDiscount() {
    _discountIsPercent = false;
    _discountInput = 0;
  }

  void clearCart({bool resetDiscount = true}) {
    _cartMap.clear();
    if (resetDiscount) {
      _discountInput = 0;
    }
    notifyListeners();
  }

  void saveTransaction(String status) {
    if (_cartMap.isEmpty) return;

    final record = TransactionRecord(
      id: 'TRX-${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}',
      dateTime: DateTime.now(),
      items: _cartMap.values
          .map(
            (e) => CartItem(
              product: e.product,
              quantity: e.quantity,
              note: e.note,
            ),
          )
          .toList(),
      subtotal: subtotal,
      tax: tax,
      discount: discount,
      total: estimatedTotal,
      status: status,
    );

    transactions.insert(0, record);
    clearCart(resetDiscount: true);
  }
}

String formatRupiah(int amount) {
  final str = amount.abs().toString();
  final buffer = StringBuffer();
  for (int i = 0; i < str.length; i++) {
    if (i > 0 && (str.length - i) % 3 == 0) {
      buffer.write('.');
    }
    buffer.write(str[i]);
  }
  return '${amount < 0 ? '-' : ''}Rp ${buffer.toString()}';
}  