import 'package:get/get.dart';
import 'package:pas_project/models/makanan_model.dart';

class CheckoutController extends GetxController {
  static const int persenPpn = 5;

  late MakananModel makanan;
  final jumlah = 1.obs;

  @override
  void onInit() {
    super.onInit();
    makanan = Get.arguments;
  }

  // "10.000" -> 10000
  int get hargaSatuan => int.parse(makanan.harga.replaceAll(".", ""));

  int get subtotal => hargaSatuan * jumlah.value;
  int get ppn => (subtotal * persenPpn / 100).round();
  int get total => subtotal + ppn;

  void tambah() {
    jumlah.value++;
  }

  void kurang() {
    if (jumlah.value > 1) {
      jumlah.value--;
    }
  }

  // 31500 -> "Rp31.500"
  String rupiah(int angka) {
    final s = angka.toString();
    final hasil = StringBuffer();
    for (int i = 0; i < s.length; i++) {
      if (i > 0 && (s.length - i) % 3 == 0) {
        hasil.write(".");
      }
      hasil.write(s[i]);
    }
    return "Rp$hasil";
  }

  void bayar() {
    final pesan = "${makanan.namaMakanan} x${jumlah.value}\nTotal bayar ${rupiah(total)}";
    Get.until((route) => route.isFirst);
    Get.snackbar("Pesanan berhasil", pesan);
  }
}