class FoodItem {
  final String id;
  final String name;
  final String category;
  final String emoji;
  final int price;

  /// Diskon langsung untuk menu ini dalam persen. 0 = tidak ada diskon.
  final int discountPercent;

  const FoodItem({
    required this.id,
    required this.name,
    required this.category,
    required this.emoji,
    required this.price,
    this.discountPercent = 0,
  });

  /// Membuat FoodItem dari model makanan milik halaman detail
  /// (memakai namaMakanan dan harga). Harga bisa berupa angka atau teks
  /// seperti "25.000".
  factory FoodItem.fromMakanan(dynamic m, {int discountPercent = 0}) {
    final nama = m.namaMakanan.toString();
    final h = m.harga;
    final price = h is num
        ? h.toInt()
        : int.tryParse(h.toString().replaceAll(RegExp(r'[^0-9]'), '')) ?? 0;
    return FoodItem(
      id: nama,
      name: nama,
      category: 'Makanan',
      emoji: '🍽️',
      price: price,
      discountPercent: discountPercent,
    );
  }

  bool get hasDiscount => discountPercent > 0;

  /// Harga setelah diskon menu.
  int get finalPrice => price - (price * discountPercent ~/ 100);
}

/// Data contoh. Nanti bisa diganti dengan data dari API.
const List<FoodItem> dummyMenu = [
  FoodItem(id: 'f1', name: 'Nasi Goreng Spesial', category: 'Makanan', emoji: '🍛', price: 25000),
  FoodItem(id: 'f2', name: 'Ayam Geprek', category: 'Makanan', emoji: '🍗', price: 22000, discountPercent: 20),
  FoodItem(id: 'f3', name: 'Mie Ayam Bakso', category: 'Makanan', emoji: '🍜', price: 18000),
  FoodItem(id: 'f4', name: 'Sate Ayam', category: 'Makanan', emoji: '🍢', price: 28000, discountPercent: 10),
  FoodItem(id: 'f5', name: 'Soto Ayam', category: 'Makanan', emoji: '🥣', price: 20000),
  FoodItem(id: 'm1', name: 'Es Teh Manis', category: 'Minuman', emoji: '🧋', price: 5000),
  FoodItem(id: 'm2', name: 'Es Jeruk', category: 'Minuman', emoji: '🍊', price: 8000, discountPercent: 15),
  FoodItem(id: 'm3', name: 'Kopi Susu', category: 'Minuman', emoji: '☕', price: 15000),
  FoodItem(id: 'c1', name: 'Pisang Goreng', category: 'Cemilan', emoji: '🍌', price: 10000, discountPercent: 20),
  FoodItem(id: 'c2', name: 'Kentang Goreng', category: 'Cemilan', emoji: '🍟', price: 12000),
];