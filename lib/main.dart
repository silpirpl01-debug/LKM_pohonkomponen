import 'package:flutter/material.dart';
import 'barang_card.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  static const List<Map<String, dynamic>> daftarBarang = [
    {
      'nama': 'Buku Tulis',
      'anggota': 3000,
      'umum': 3500,
      'stok': 40,
      'kategori': 'Alat Tulis',
    },
    {
      'nama': 'Pulpen',
      'anggota': 2500,
      'umum': 3000,
      'stok': 25,
      'kategori': 'Alat Tulis',
    },
    {
      'nama': 'Roti',
      'anggota': 5000,
      'umum': 5500,
      'stok': 15,
      'kategori': 'Makanan',
    },
    {
      'nama': 'Pensil',
      'anggota': 2000,
      'umum': 2500,
      'stok': 30,
      'kategori': 'Alat Tulis',
    },
    {
      'nama': 'Penghapus',
      'anggota': 1500,
      'umum': 2000,
      'stok': 20,
      'kategori': 'Alat Tulis',
    },
    {
      'nama': 'Penggaris',
      'anggota': 2500,
      'umum': 3000,
      'stok': 18,
      'kategori': 'Alat Tulis',
    },
    {
      'nama': 'Spidol',
      'anggota': 4000,
      'umum': 4500,
      'stok': 12,
      'kategori': 'Alat Tulis',
    },
    {
      'nama': 'Buku Gambar',
      'anggota': 5000,
      'umum': 6000,
      'stok': 0,
      'kategori': 'Alat Tulis',
    },
    {
      'nama': 'Lem Kertas',
      'anggota': 3500,
      'umum': 4000,
      'stok': 14,
      'kategori': 'Alat Tulis',
    },
    {
      'nama': 'Tempat Pensil',
      'anggota': 10000,
      'umum': 12000,
      'stok': 10,
      'kategori': 'Aksesoris',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final barangTersedia =
        daftarBarang.where((barang) => barang['stok'] > 0).toList();

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Koperasi Sekolah'),
        ),
        body: ListView.builder(
          itemCount: barangTersedia.length,
          itemBuilder: (context, index) {
            final barang = barangTersedia[index];

            return BarangCard(
              nama: barang['nama'],
              hargaAnggota: barang['anggota'],
              stok: barang['stok'],
              kategori: barang['kategori'],

              // Barang dengan stok sedikit akan disorot
              sorot: barang['stok'] <= 15,
            );
          },
        ),
      ),
    );
  }
}