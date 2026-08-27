import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // Data barang koperasi
  static const List<Map<String, dynamic>> daftarBarang = [
    {
      'nama': 'Buku Tulis',
      'anggota': 3000,
      'umum': 3500,
      'stok': 40,
    },
    {
      'nama': 'Pulpen',
      'anggota': 2500,
      'umum': 3000,
      'stok': 25,
    },
    {
      'nama': 'Roti',
      'anggota': 5000,
      'umum': 5500,
      'stok': 15,
    },
    {
      'nama': 'Pensil',
      'anggota': 2000,
      'umum': 2500,
      'stok': 30,
    },
    {
      'nama': 'Penghapus',
      'anggota': 1500,
      'umum': 2000,
      'stok': 20,
    },
    {
      'nama': 'Penggaris',
      'anggota': 2500,
      'umum': 3000,
      'stok': 18,
    },
    {
      'nama': 'Spidol',
      'anggota': 4000,
      'umum': 4500,
      'stok': 12,
    },
    {
      'nama': 'Buku Gambar',
      'anggota': 5000,
      'umum': 6000,
      'stok': 22,
    },
    {
      'nama': 'Lem Kertas',
      'anggota': 3500,
      'umum': 4000,
      'stok': 14,
    },
    {
      'nama': 'Tempat Pensil',
      'anggota': 10000,
      'umum': 12000,
      'stok': 10,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Koperasi Sekolah'),
        ),
        body: ListView.builder(
          itemCount: daftarBarang.length,
          itemBuilder: (context, index) {
            final barang = daftarBarang[index];

            return Card(
              elevation: 4,
              margin: const EdgeInsets.all(12),
              child: ListTile(
                leading: const Icon(Icons.menu_book),
                title: Text(
                  barang['nama'],
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                subtitle: Text(
                  'Anggota Rp${barang['anggota']} | '
                  'Umum Rp${barang['umum']}',
                ),
                trailing: Text(
                  'Stok ${barang['stok']}',
                  style: TextStyle(
                    color: barang['stok'] == 0
                        ? Colors.red
                        : Colors.black,
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}