import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_project/controllers/checkout_controller.dart';

class CheckoutPage extends StatelessWidget {
  const CheckoutPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(CheckoutController());
    final makanan = controller.makanan;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Checkout"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Ringkasan makanan
            Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(
                    makanan.gambarPath,
                    width: 80,
                    height: 80,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        makanan.namaMakanan,
                        style: const TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 4),
                      Text("${controller.rupiah(controller.hargaSatuan)} / porsi"),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Jumlah porsi
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Jumlah",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                Row(
                  children: [
                    IconButton(
                      onPressed: controller.kurang,
                      icon: const Icon(Icons.remove_circle_outline),
                    ),
                    Obx(() => Text(
                      "${controller.jumlah.value}",
                      style: const TextStyle(fontSize: 18),
                    )),
                    IconButton(
                      onPressed: controller.tambah,
                      icon: const Icon(Icons.add_circle_outline),
                    ),
                  ],
                ),
              ],
            ),
            const Divider(height: 32),

            // Rincian pembayaran
            Obx(() => Column(
              children: [
                _baris("Subtotal", controller.rupiah(controller.subtotal)),
                const SizedBox(height: 8),
                _baris("PPN (${CheckoutController.persenPpn}%)",
                    controller.rupiah(controller.ppn)),
                const Divider(height: 32),
                _baris("Total bayar", controller.rupiah(controller.total),
                    tebal: true),
              ],
            )),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              onPressed: controller.bayar,
              child: const Text("Bayar", style: TextStyle(fontSize: 18)),
            ),
          ),
        ),
      ),
    );
  }

  Widget _baris(String label, String nilai, {bool tebal = false}) {
    final style = TextStyle(
      fontSize: tebal ? 18 : 16,
      fontWeight: tebal ? FontWeight.bold : FontWeight.normal,
    );
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: style),
        Text(nilai, style: style),
      ],
    );
  }
}