import 'menu.dart';

class Pesanan {
  final Menu menu;
  int jumlah;

  Pesanan({required this.menu, this.jumlah = 1});

  double get totalHarga => menu.harga*jumlah;
}