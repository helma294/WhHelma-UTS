import 'package:flutter/material.dart';
import '../models/menu.dart';
import '../models/pesanan.dart';
import 'pesanan_view.dart';

class MenuView extends StatefulWidget {
  const MenuView({super.key});

  @override
  State<MenuView> createState() => _MenuViewState();
}

class _MenuViewState extends State<MenuView> {
  List<Menu> daftarMenu = [
    Menu(gambar: 'assets/images/nasi_goreng.jpg', nama: 'Nasi Goreng', harga: 15000),
    Menu(gambar: 'assets/images/mie_ayam.jpg', nama: 'Mie Ayam', harga: 12000),
    Menu(gambar: 'assets/images/es_teh.jpg', nama: 'Es Teh', harga: 5000),
  ];

  final List<Pesanan> daftarPesanan = [];

  void tambahPesanan(Menu menu) {
    final index = daftarPesanan.indexWhere((p) => p.menu.nama == menu.nama);
    if (index >= 0) {
      daftarPesanan[index].jumlah++;
    } else {
      daftarPesanan.add(Pesanan(menu: menu));
    }
    setState(() {});
  }

  void showPesanSnackBar(String namaMenu) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$namaMenu berhasil ditambahkan ke keranjang'),
        backgroundColor: Colors.green,
        duration: const Duration(seconds: 1),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: Colors.orange,
        title: const Text(
          '🍽 Daftar Menu',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart_outlined),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => PesananView(pesananList: daftarPesanan),
                ),
              );
            },
          )
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: daftarMenu.length,
        itemBuilder: (context, index) {
          final menu = daftarMenu[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            elevation: 3,
            child: ListTile(
              contentPadding: const EdgeInsets.all(8),
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.asset(
                  menu.gambar,
                  width: 60,
                  height: 60,
                  fit: BoxFit.cover,
                ),
              ),
              title: Text(
                menu.nama,
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  'Rp ${menu.harga.toStringAsFixed(0)}',
                  style: TextStyle(
                    color: Colors.orange[900],
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              trailing: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                onPressed: () {
                  tambahPesanan(menu);
                  showPesanSnackBar(menu.nama);
                },
                child: const Text(
                  "Tambah",
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
