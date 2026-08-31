import 'package:flutter/material.dart';
import 'keranjang_item.dart';

class BarangCard extends StatelessWidget {
  final String nama;
  final int hargaAnggota;
  final int stok;
  final String kategori;
  final bool sorot;

  const BarangCard({
    super.key,
    required this.nama,
    required this.hargaAnggota,
    required this.stok,
    required this.kategori,
    this.sorot = false,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: sorot ? 8 : 4,
      margin: const EdgeInsets.all(12),
      child: ListTile(
        leading: const Icon(
          Icons.menu_book,
          color: Colors.black,
        ),
        title: Row(
          children: [
            Expanded(
              child: Text(
                nama,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: sorot ? Colors.black87 : Colors.black,
                ),
              ),
            ),

            // Label kategori tanpa warna biru
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 8,
                vertical: 4,
              ),
              child: Text(
                kategori,
                style: const TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey,
                ),
              ),
            ),
          ],
        ),
        subtitle: Text(
          'Anggota Rp$hargaAnggota | stok: $stok',
        ),
        trailing: KeranjangItem(
          stok: stok,
          harga: hargaAnggota,
        ),
      ),
    );
  }
}