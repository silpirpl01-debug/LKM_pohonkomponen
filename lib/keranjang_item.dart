import 'package:flutter/material.dart';

class KeranjangItem extends StatelessWidget {
  final int stok;
  final int harga;
  final int jumlah;

  const KeranjangItem({
    super.key,
    required this.stok,
    required this.harga,
    this.jumlah = 1,
  });

  @override
  Widget build(BuildContext context) {
    int totalHarga = jumlah * harga;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          icon: const Icon(Icons.remove),
          onPressed: () {},
        ),

        Column(
          children: [
            Text(jumlah.toString()),
            Text(
              'Rp$totalHarga',
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),

        IconButton(
          icon: const Icon(Icons.add),
          onPressed: () {},
        ),
      ],
    );
  }
}