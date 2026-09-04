import 'package:flutter/material.dart';

class KeranjangItem extends StatefulWidget {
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
  State<KeranjangItem> createState() => _KeranjangItemState();
}

class _KeranjangItemState extends State<KeranjangItem> {
  late int jumlah;

  @override
  void initState() {
    super.initState();
    print('initState dipanggil');
    jumlah = widget.jumlah;
  }

  @override
  void dispose() {
    print('dispose dipanggil');
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    print('build dipanggil');

    final totalHarga = jumlah * widget.harga;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          icon: const Icon(Icons.remove),
          onPressed: jumlah > 0
              ? () {
                  setState(() {
                    jumlah--;
                  });
                }
              : null,
        ),

        Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              '$jumlah',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              'Rp$totalHarga',
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),

        IconButton(
          icon: const Icon(Icons.add),
          onPressed: jumlah < widget.stok
              ? () {
                  setState(() {
                    jumlah++;
                  });
                }
              : null,
        ),
      ],
    );
  }
}