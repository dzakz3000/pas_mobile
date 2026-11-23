import 'package:get/get.dart';

import '../models/makanan_model.dart';

class ListMakananController extends GetxController {
  // Data makanan masih hardcoded
  final dataMakanan = <MakananModel>[
    MakananModel(
      namaMakanan: 'Nasi Goreng Spesial',
      harga: '25.000',
      rating: '⭐⭐⭐⭐⭐',
      review: 'Nasi gorengnya bumbunya enak meresap',
      deskripsi:
      'Nasi goreng bumbu rempah dengan telur mata sapi, ayam suwir, dan kerupuk',
      gambarPath: 'assets/images/nasgor.jpg',
    ),
    MakananModel(
      namaMakanan: 'Ayam Bakar Madu',
      harga: '30.000',
      rating: '⭐⭐⭐⭐⭐',
      review: 'Ayam bakarnya enak smoky',
      deskripsi:
      'Ayam bakar olesan madu murni lengkap dengan sambal terasi dan lalapan.',
      gambarPath: 'assets/images/kangkung.jpg',
    ),
    MakananModel(
      namaMakanan: 'Sate ayam madura',
      harga: '28.000',
      rating: '⭐⭐⭐⭐',
      review: 'Satenya enak',
      deskripsi:
      '10 Tusuk sate ayam daging pilihan dengan siraman bumbu kacang kental.',
      gambarPath: 'assets/images/geprek.jpg',
    ),
    MakananModel(
      namaMakanan: 'Mie ayam bakso',
      harga: '20.000',
      rating: '⭐⭐⭐⭐',
      review: 'Mie nya enak kualitasnya bagus, kuahnya kaldunya segar',
      deskripsi:
      'Mie kenyal dengan topping ayam kecap, sawi hijau, dan 2 butir bakso sapi.',
      gambarPath: 'assets/images/sate.jpg',
    ),
    MakananModel(
      namaMakanan: 'Es Teh Manis Jumbo',
      harga: '8.000',
      rating: '⭐⭐⭐⭐⭐',
      review: 'Es tehnya manisnya pas segar sekali',
      deskripsi:
      'Minuman teh melati segar dengan gula asli dan es batu kristal.',
      gambarPath: 'assets/images/gulai.jpg',
    ),
  ].obs;

  void hapus(MakananModel makanan) {
    dataMakanan.remove(makanan);
  }
}