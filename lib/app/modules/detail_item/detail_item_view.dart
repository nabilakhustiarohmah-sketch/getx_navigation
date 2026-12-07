
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DetailItemView extends StatelessWidget {
  const DetailItemView({super.key});

  @override
  Widget build(BuildContext context) {
    final args = (Get.arguments as Map?) ?? {};

    final id = args['id'] ?? '-';
    final nama = args['name'] ?? '-';
    final deskripsi = args['description'] ?? '-';
    final kategori = args['category'] ?? '-';
    final imagePath = args['imagePath'];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Item'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Gambar Produk
            Container(
              width: double.infinity,
              height: 230,
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(18),
              ),
              child: imagePath != null
                  ? ClipRRect(
                borderRadius: BorderRadius.circular(18),
                child: Image.asset(
                  imagePath,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) {
                    return const Icon(
                      Icons.image_not_supported,
                      size: 70,
                      color: Colors.grey,
                    );
                  },
                ),
              )
                  : const Icon(
                Icons.image_not_supported,
                size: 70,
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 24),

            // Nama Produk
            Text(
              nama.toString(),
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            // Kategori Produk
            Chip(
              label: Text(kategori.toString()),
              backgroundColor: Colors.blue.shade50,
              labelStyle: const TextStyle(color: Colors.blue),
            ),

            const SizedBox(height: 20),

            // Informasi Produk
            const Text(
              'Informasi Produk',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            Text(
              'ID Produk: $id',
              style: const TextStyle(fontSize: 15),
            ),

            const SizedBox(height: 12),

            const Text(
              'Deskripsi Produk:',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 15,
              ),
            ),

            const SizedBox(height: 6),

            Text(
              deskripsi.toString(),
              style: const TextStyle(fontSize: 15),
            ),

            const Spacer(),

            // Tombol Kembali
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () => Get.back(),
                child: const Text('Kembali'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
