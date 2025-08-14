import 'package:flutter/material.dart';
import '../models/pesanan.dart';

class PesananView extends StatefulWidget {
  final List<Pesanan> pesananList;

  const PesananView({super.key, required this.pesananList});

  @override
  State<PesananView> createState() => _PesananViewState();
}

class _PesananViewState extends State<PesananView> {
  void tambahJumlah(int index) {
    setState(() {
      widget.pesananList[index].jumlah++;
    });
  }

  void kurangiJumlah(int index) {
    setState(() {
      if (widget.pesananList[index].jumlah > 1) {
        widget.pesananList[index].jumlah--;
      } else {
        widget.pesananList.removeAt(index);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    double totalHargaPesanan = 0;
    int totalJumlahPesanan = 0;

    for (var pesanan in widget.pesananList) {
      totalHargaPesanan += pesanan.totalHarga;
      totalJumlahPesanan += pesanan.jumlah;
    }

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: Colors.orange,
        title: const Text(
          '🛒 Pesanan Anda',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
        ),
      ),
      body: widget.pesananList.isEmpty
          ? const Center(
              child: Text(
                'Belum ada pesanan',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: widget.pesananList.length,
              itemBuilder: (context, index) {
                final pesanan = widget.pesananList[index];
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
                        pesanan.menu.gambar,
                        width: 60,
                        height: 60,
                        fit: BoxFit.cover,
                      ),
                    ),
                    title: Text(
                      pesanan.menu.nama,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Harga: Rp ${pesanan.menu.harga.toStringAsFixed(0)}'),
                          Text('Total: Rp ${pesanan.totalHarga.toStringAsFixed(0)}'),
                        ],
                      ),
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          style: IconButton.styleFrom(
                            backgroundColor: Colors.orange,
                          ),
                          icon: const Icon(Icons.remove, color: Colors.white),
                          onPressed: () => kurangiJumlah(index),
                        ),
                        Text(
                          pesanan.jumlah.toString(),
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        IconButton(
                          style: IconButton.styleFrom(
                            backgroundColor: Colors.orange,
                          ),
                          icon: const Icon(Icons.add, color: Colors.white),
                          onPressed: () => tambahJumlah(index),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
        decoration: const BoxDecoration(
          color: Colors.orange,
          borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
        ),
        child: Text(
          'Total: $totalJumlahPesanan item | Rp ${totalHargaPesanan.toStringAsFixed(0)}',
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
