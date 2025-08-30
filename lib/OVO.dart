import 'package:flutter/material.dart';

class OVOHomePage extends StatelessWidget {
  const OVOHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4, // jumlah tab
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          title: const Text("OVO Mockup"),
          backgroundColor: Colors.purple.shade700,
          bottom: const TabBar(
            indicatorColor: Colors.purple,
            labelColor: Colors.purple,
            unselectedLabelColor: Colors.grey,
            tabs: [
              Tab(text: "Favorit"),
              Tab(text: "Pilihan Lain"),
              Tab(text: "Grab"),
              Tab(text: "Finansial"),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            // Tab Favorit
            ServicesGrid(services: [
              {"icon": Icons.account_balance_wallet, "label": "Nabung"},
              {"icon": Icons.money, "label": "Pinjaman"},
              {"icon": Icons.credit_card, "label": "Uang Elektronik"},
              {"icon": Icons.request_page, "label": "Angsuran"},
              {"icon": Icons.phone_android, "label": "Pulsa/Paket Data"},
              {"icon": Icons.flash_on, "label": "PLN"},
              {"icon": Icons.water_drop, "label": "Air PDAM"},
              {"icon": Icons.tv, "label": "Internet & TV Kabel"},
            ]),

            // Tab Pilihan Lain
            ServicesGrid(services: [
              {"icon": Icons.directions_car, "label": "Transport"},
              {"icon": Icons.fastfood, "label": "Makanan"},
              {"icon": Icons.shopping_cart, "label": "Belanja"},
              {"icon": Icons.local_offer, "label": "Promo"},
            ]),

            // Tab Grab
            ServicesGrid(services: [
              {"icon": Icons.delivery_dining, "label": "GrabFood"},
              {"icon": Icons.local_taxi, "label": "GrabCar"},
              {"icon": Icons.motorcycle, "label": "GrabBike"},
            ]),

            // Tab Finansial
            ServicesGrid(services: [
              {"icon": Icons.savings, "label": "Investasi"},
              {"icon": Icons.insights, "label": "Reksa Dana"},
              {"icon": Icons.security, "label": "Asuransi"},
            ]),
          ],
        ),
      ),
    );
  }
}

class ServicesGrid extends StatelessWidget {
  final List<Map<String, dynamic>> services;

  const ServicesGrid({super.key, required this.services});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4, // 4 kolom biar rapih kayak di OVO
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.8,
      ),
      itemCount: services.length,
      itemBuilder: (context, index) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircleAvatar(
              radius: 28,
              backgroundColor: Colors.purple.shade100,
              child: Icon(
                services[index]["icon"],
                size: 28,
                color: Colors.purple,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              services[index]["label"],
              style: const TextStyle(fontSize: 12),
              textAlign: TextAlign.center,
            ),
          ],
        );
      },
    );
  }
}
