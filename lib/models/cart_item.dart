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

  int get subtotal => product.price * quantity;
}

class TransactionRecord {
  final String id;
  final DateTime dateTime;
  final List<CartItem> items;
  final int subtotal;
  final int tax;
  final int discount;
  final int total;
  final String status; //** 'Selesai' atau 'Draft' */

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