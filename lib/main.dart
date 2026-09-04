import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final TextEditingController cariController = TextEditingController();

  final List<Map<String, dynamic>> daftarBarang = [
    {
      'nama': 'Buku Tulis',
      'anggota': 3000,
      'stok': 40,
      'kategori': 'Alat Tulis',
    },
    {
      'nama': 'Pulpen',
      'anggota': 2500,
      'stok': 25,
      'kategori': 'Alat Tulis',
    },
    {
      'nama': 'Pensil',
      'anggota': 2000,
      'stok': 30,
      'kategori': 'Alat Tulis',
    },
    {
      'nama': 'Penghapus',
      'anggota': 1500,
      'stok': 20,
      'kategori': 'Alat Tulis',
    },
    {
      'nama': 'Roti',
      'anggota': 5000,
      'stok': 15,
      'kategori': 'Makanan',
    },
    {
      'nama': 'Air Mineral',
      'anggota': 3000,
      'stok': 20,
      'kategori': 'Minuman',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final hasilCari = daftarBarang.where((barang) {
      return barang['nama']
          .toString()
          .toLowerCase()
          .contains(cariController.text.toLowerCase());
    }).toList();

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Koperasi Sekolah'),
        ),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(12),
              child: TextField(
                controller: cariController,
                onChanged: (value) {
                  setState(() {});
                },
                decoration: InputDecoration(
                  hintText: 'Cari barang...',
                  prefixIcon: const Icon(Icons.search),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),

            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: hasilCari.length,

                // BAGIAN INI SUDAH BENAR
                gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 1.7,
                ),

                itemBuilder: (context, index) {
                  final barang = hasilCari[index];

                  return BarangCard(
                    nama: barang['nama'],
                    hargaAnggota: barang['anggota'],
                    stok: barang['stok'],
                    kategori: barang['kategori'],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class BarangCard extends StatelessWidget {
  final String nama;
  final int hargaAnggota;
  final int stok;
  final String kategori;

  const BarangCard({
    super.key,
    required this.nama,
    required this.hargaAnggota,
    required this.stok,
    required this.kategori,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              nama,
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 6),
            Text('Kategori: $kategori'),
            Text('Harga: Rp$hargaAnggota'),
            Text('Stok: $stok'),
          ],
        ),
      ),
    );
  }
}