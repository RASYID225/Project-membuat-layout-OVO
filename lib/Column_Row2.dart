import 'package:flutter/material.dart';
import 'package:widget_application1/Column_Row.dart';

class ColumnRow2 extends StatelessWidget {
  const ColumnRow2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.purple,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Bagian saldo
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("OVO Cash", style: TextStyle(color: Colors.white)),
                  const Text("Rp. 1.000.000", 
                      style: TextStyle(color: Colors.white, fontSize: 20)),
                  const SizedBox(height: 20),
                ],
              ),
            ),

            // Bagian menu horizontal
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _menuItem(Icons.add, "Top Up"),
                  _menuItem(Icons.send, "Transfer"),
                  _menuItem(Icons.account_balance, "Tarik Tunai"),
                  _menuItem(Icons.history, "History"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _menuItem(IconData icon, String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        children: [
          Icon(icon, color: Colors.white, size: 30),
          const SizedBox(height: 8),
          Text(title, style: const TextStyle(color: Colors.white)),
        ],
      ),
    );
  }
}
