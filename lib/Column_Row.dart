import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ColumnRow extends StatelessWidget {
  const ColumnRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 229, 158, 242),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(15.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "OVO",
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: Colors.deepPurple,
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.percent_sharp, color: Colors.purple[600]),
                        SizedBox(width: 5),
                        Text(
                          "Promo",
                          style: TextStyle(color: Colors.purple[600]),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Container(
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.purple, Colors.blue.shade400],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("OVO Cash"),
                    Row(
                      children: [
                        Text("Total Saldo"),
                        Icon(Icons.remove_red_eye),
                        SizedBox(width: 5),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Rp. 1.000.000"),
                        Container(
                          padding: EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            "1.000 Point",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                    ),
                    
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Container( 
                      margin: EdgeInsets.only(top: 20),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          _menuItem(Icons.add_circle_outline, "Top Up"),
                          _menuItem(Icons.send, "Transfer"),
                          _menuItem(Icons.account_balance, "Tarik Tunai"),
                          _menuItem(Icons.history, "History"),
                        ],
                      ),
                    ),
                ),
                  ],
                ),
              ),
            ),
            Padding(
                padding: const EdgeInsets.all(16.0),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 6,
                        offset: Offset(0, 3),
                      ),
                    ],
                  ),
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      // Ikon Promo
                      CircleAvatar(
                        backgroundColor: Colors.purple.shade100,
                        child: const Icon(Icons.savings, color: Colors.purple),
                      ),
                      const SizedBox(width: 12),
                      // Text promo
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text(
                              "Mau bunga 5%? Yuk, upgrade ke OVO Nabung! Mudah, cepet, dan cuan! ✨",
                              style: TextStyle(fontSize: 13),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      // Tombol
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.purple,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          padding: EdgeInsets.symmetric(
                              horizontal: 14, vertical: 10),
                        ),
                        onPressed: () {},
                        child: const Text(
                          "Cek OVO Nabung",
                          style: TextStyle(fontSize: 12, color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            Expanded(
              child: DefaultTabController(
                length: 4,
                child: Column(
                  children: [
                    const TabBar(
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
                    Expanded(
                      child: const TabBarView(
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
                  ],
                ),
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
          Icon(icon, color: Colors.white, size: 25),
          const SizedBox(height: 8),
          Text(title, style: const TextStyle(color: Colors.white)),
        ],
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
              radius: 20,
              backgroundColor: Colors.purple.shade100,
              child: Icon(
                services[index]["icon"],
                size: 20,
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
