import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_project/pages/cart_page.dart';
import 'package:pas_project/pages/checkout_page.dart';

import '../controllers/cart_controller.dart';
import '../controllers/detail_makanan_controller.dart';
import '../models/food_item.dart';

class DetailMakananPage extends StatelessWidget {
  const DetailMakananPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(DetailMakananController());
    final makanan = controller.makanan;
    final cart = CartController.instance;

    return Scaffold(
      appBar: AppBar(
        title: Text(makanan.namaMakanan),
        actions: [
          // Ikon keranjang + badge jumlah item
          ListenableBuilder(
            listenable: cart,
            builder: (context, _) => IconButton(
              onPressed: () => Get.to(() => const CartPage()),
              icon: Badge(
                label: Text('${cart.totalItems}'),
                isLabelVisible: cart.totalItems > 0,
                child: const Icon(Icons.shopping_cart_outlined),
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                makanan.gambarPath,
                height: 200,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  height: 200,
                  color: Colors.grey[300],
                  child: const Icon(Icons.fastfood, size: 48),
                ),
              ),
            ),
            const SizedBox(height: 16),

            Text(
              makanan.namaMakanan,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),

            Text(
              'Harga: Rp${makanan.harga}',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 12),

            Text(
              'Rating: ${makanan.rating}',
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 12),

            const Text(
              'Review:',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            Text(
              makanan.review,
              style: const TextStyle(fontSize: 15),
            ),
            const SizedBox(height: 12),

            const Text(
              'Deskripsi:',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            Text(
              makanan.deskripsi,
              style: const TextStyle(fontSize: 15),
            ),
          ],
        ),
      ),

      // Tombol di bawah layar: Tambah ke Keranjang + Checkout
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                width: double.infinity,
                height: 50,
                child: OutlinedButton.icon(
                  onPressed: () {
                    cart.add(FoodItem.fromMakanan(makanan));
                    Get.snackbar(
                      'Keranjang',
                      '${makanan.namaMakanan} ditambahkan ke keranjang',
                      snackPosition: SnackPosition.TOP,
                      duration: const Duration(seconds: 2),
                    );
                  },
                  icon: const Icon(Icons.add_shopping_cart),
                  label: const Text(
                    'Tambah ke Keranjang',
                    style: TextStyle(fontSize: 18),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    Get.to(() => const CheckoutPage(),
                        arguments: controller.makanan);
                  },
                  child: const Text('Checkout', style: TextStyle(fontSize: 18)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}