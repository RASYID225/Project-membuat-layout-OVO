import 'package:flutter/material.dart';

class TabListViewExample extends StatelessWidget {
  const TabListViewExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.purple.shade200, // warna background sesuai gambar
      body: SafeArea(
        child: SizedBox(
          height: 50, // tinggi bar menu
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Text(
                  "Favorit",
                  style: TextStyle(
                    color: Colors.deepPurple, // warna teks aktif
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Text(
                  "Pilihan Lain",
                  style: TextStyle(
                    color: Colors.grey.shade700, // warna teks tidak aktif
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Text(
                  "Grab",
                  style: TextStyle(
                    color: Colors.grey.shade700,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Text(
                  "Finansial",
                  style: TextStyle(
                    color: Colors.grey.shade700,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
