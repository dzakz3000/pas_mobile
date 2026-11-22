import 'package:get/get.dart';

import '../models/makanan_model.dart';

class ListMakananController extends GetxController {
  // Data makanan masih hardcoded
  final dataMakanan = <MakananModel>[
    MakananModel(
      namaMakanan: 'Soto ayam',
      harga: '10.000',
      rating: '⭐⭐⭐⭐⭐',
      review: 'Sotonya enak kuahnya mantap',
      deskripsi:
      'Soto ayam dengan kuah kaldu kuning yang gurih dan kaya rempah, disajikan lengkap dengan suwiran ayam, bihun, tauge, irisan telur, serta taburan bawang goreng.',
      gambarPath: 'assets/images/soto.jpg',
    ),
    MakananModel(
      namaMakanan: 'Ca kangkung',
      harga: '8.000',
      rating: '⭐⭐⭐⭐⭐',
      review: 'Ca kangkungnya fresh enak pedasnya pas',
      deskripsi:
      'Tumis kangkung segar pilihan yang dimasak dengan bumbu bawang putih, cabai, dan saus tiram, menghasilkan tekstur sayur yang tetap renyah dan gurih.',
      gambarPath: 'assets/images/kangkung.jpg',
    ),
    MakananModel(
      namaMakanan: 'Ayam geprek',
      harga: '12.000',
      rating: '⭐⭐⭐⭐',
      review: 'Sambelnya enak bikin nagih',
      deskripsi:
      'Ayam goreng tepung crispy yang digeprek bersama sambal bawang ulek segar yang pedasnya nampol dan bikin ketagihan, cocok disantap dengan nasi hangat.',
      gambarPath: 'assets/images/geprek.jpg',
    ),
    MakananModel(
      namaMakanan: 'Sate kambing',
      harga: '15.000',
      rating: '⭐⭐⭐⭐',
      review: 'Satenya tidak bau amis atau prengus enak sekali',
      deskripsi:
      'Potongan daging kambing empuk pilihan yang dibakar menggunakan arang, disajikan dengan bumbu kecap manis, irisan bawang merah segar, dan potongan cabai rawit.',
      gambarPath: 'assets/images/sate.jpg',
    ),
    MakananModel(
      namaMakanan: 'Gulai kambing',
      harga: '14.000',
      rating: '⭐⭐⭐⭐⭐',
      review: 'Gulainya enak sekali kuahnya enak',
      deskripsi:
      'Olahan daging kambing berkuah santan kental dengan bumbu rempah nusantara yang kuat (seperti kapulaga, cengkeh, dan serai), menghasilkan rasa yang gurih dan harum.',
      gambarPath: 'assets/images/gulai.jpg',
    ),
  ].obs;

  void hapus(MakananModel makanan) {
    dataMakanan.remove(makanan);
  }
}