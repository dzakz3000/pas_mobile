import 'package:flutter/foundation.dart';

import '../models/food_item.dart';
import '../utils/rupiah.dart';

/// Satu baris di keranjang: makanan + jumlahnya.
class CartLine {
  final FoodItem food;
  int qty;

  CartLine({required this.food, this.qty = 1});

  int get normalSubtotal => food.price * qty;
  int get subtotal => food.finalPrice * qty;
}

/// Kode promo tambahan di atas diskon menu.
class PromoCode {
  final String code;
  final String description;
  final int percent; // diskon persen (0 kalau pakai potongan tetap)
  final int flat; // potongan tetap dalam rupiah
  final int minPurchase; // minimal belanja (setelah diskon menu)
  final int maxDiscount; // batas maksimal potongan, 0 = tanpa batas

  const PromoCode({
    required this.code,
    required this.description,
    this.percent = 0,
    this.flat = 0,
    this.minPurchase = 0,
    this.maxDiscount = 0,
  });

  int discountFor(int subtotal) {
    if (subtotal < minPurchase) return 0;
    var d = percent > 0 ? subtotal * percent ~/ 100 : flat;
    if (maxDiscount > 0 && d > maxDiscount) d = maxDiscount;
    if (d > subtotal) d = subtotal;
    return d;
  }
}

class CartController extends ChangeNotifier {
  CartController._();
  static final CartController instance = CartController._();

  static const List<PromoCode> availablePromos = [
    PromoCode(
      code: 'DISKON5K',
      description: 'Potongan Rp5.000, min. belanja Rp30.000',
      flat: 5000,
      minPurchase: 30000,
    ),
    PromoCode(
      code: 'HEMAT10',
      description: 'Diskon 10% (maks. Rp20.000), min. belanja Rp50.000',
      percent: 10,
      minPurchase: 50000,
      maxDiscount: 20000,
    ),
    PromoCode(
      code: 'MAKAN20',
      description: 'Diskon 20% (maks. Rp30.000), min. belanja Rp100.000',
      percent: 20,
      minPurchase: 100000,
      maxDiscount: 30000,
    ),
  ];

  final Map<String, CartLine> _lines = {};
  PromoCode? _promo;

  List<CartLine> get lines => _lines.values.toList();
  PromoCode? get promo => _promo;
  bool get isEmpty => _lines.isEmpty;

  int qtyOf(String foodId) => _lines[foodId]?.qty ?? 0;

  int get totalItems => _lines.values.fold<int>(0, (sum, l) => sum + l.qty);

  /// Total harga normal (sebelum diskon apa pun).
  int get normalTotal =>
      _lines.values.fold<int>(0, (sum, l) => sum + l.normalSubtotal);

  /// Total setelah diskon menu, sebelum kode promo.
  int get subtotal => _lines.values.fold<int>(0, (sum, l) => sum + l.subtotal);

  int get menuDiscount => normalTotal - subtotal;

  int get promoDiscount => _promo?.discountFor(subtotal) ?? 0;

  /// False kalau promo dipasang tapi belanja belum memenuhi syarat minimal.
  bool get promoActive => _promo != null && promoDiscount > 0;

  /// PPN dalam persen.
  static const int ppnPercent = 5;

  /// Jumlah setelah diskon menu dan promo, sebelum PPN.
  int get taxableAmount => subtotal - promoDiscount;

  /// PPN dihitung dari jumlah setelah semua diskon (dibulatkan).
  int get ppn => (taxableAmount * ppnPercent / 100).round();

  int get total => taxableAmount + ppn;

  void add(FoodItem food) {
    final line = _lines[food.id];
    if (line == null) {
      _lines[food.id] = CartLine(food: food);
    } else {
      line.qty++;
    }
    notifyListeners();
  }

  void decrease(String foodId) {
    final line = _lines[foodId];
    if (line == null) return;
    if (line.qty <= 1) {
      _lines.remove(foodId);
    } else {
      line.qty--;
    }
    notifyListeners();
  }

  void remove(String foodId) {
    _lines.remove(foodId);
    notifyListeners();
  }

  void clear() {
    _lines.clear();
    _promo = null;
    notifyListeners();
  }

  /// Mengembalikan pesan error, atau null kalau berhasil.
  String? applyPromo(String input) {
    final code = input.trim().toUpperCase();
    if (code.isEmpty) return 'Masukkan kode promo dulu';

    PromoCode? found;
    for (final p in availablePromos) {
      if (p.code == code) {
        found = p;
        break;
      }
    }
    if (found == null) return 'Kode promo tidak ditemukan';
    if (subtotal < found.minPurchase) {
      return 'Belanja minimal ${rupiah(found.minPurchase)} untuk kode $code';
    }

    _promo = found;
    notifyListeners();
    return null;
  }

  void removePromo() {
    _promo = null;
    notifyListeners();
  }
}