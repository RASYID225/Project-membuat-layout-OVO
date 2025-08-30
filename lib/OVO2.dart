import 'package:flutter/material.dart';

class OvoHomePage2 extends StatelessWidget {
  const OvoHomePage2({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        backgroundColor: Colors.grey[100],
        body: SafeArea(
          child: Column(
            children: [
              // 🔹 Header OVO Cash
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.purple, Colors.blue.shade400],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(20),
                    bottomRight: Radius.circular(20),
                  ),
                ),
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // OVO Cash info
                    Text(
                      "OVO Cash",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      "Total Saldo",
                      style: TextStyle(color: Colors.white70, fontSize: 12),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      "Rp 19.075",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),
                    const SizedBox(height: 12),
                    // Row buttons
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: const [
                        IconMenu(icon: Icons.add, label: "Top Up"),
                        IconMenu(icon: Icons.send, label: "Transfer"),
                        IconMenu(icon: Icons.money, label: "Tarik Tunai"),
                        IconMenu(icon: Icons.history, label: "History"),
                      ],
                    ),
                  ],
                ),
              ),

              // 🔹 Promo Card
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

              // 🔹 TabBar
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

              // 🔹 Isi Tab (Grid menu)
              Expanded(
                child: TabBarView(
                  children: [
                    // Tab Favorit
                    ServicesGrid(services: [
                      {"icon": Icons.account_balance, "label": "Nabung"},
                      {"icon": Icons.attach_money, "label": "Pinjaman"},
                      {"icon": Icons.credit_card, "label": "Uang Elektronik"},
                      {"icon": Icons.request_page, "label": "Angsuran Kredit"},
                      {"icon": Icons.phone_android, "label": "Pulsa/Paket Data"},
                      {"icon": Icons.flash_on, "label": "PLN"},
                      {"icon": Icons.water_drop, "label": "Air PDAM"},
                      {"icon": Icons.tv, "label": "Internet & TV Kabel"},
                    ]),

                    // Tab Pilihan Lain
                    ServicesGrid(services: [
                      {"icon": Icons.shopping_cart, "label": "Belanja"},
                      {"icon": Icons.local_offer, "label": "Promo"},
                      {"icon": Icons.qr_code, "label": "QR Code"},
                    ]),

                    // Tab Grab
                    ServicesGrid(services: [
                      {"icon": Icons.motorcycle, "label": "GrabBike"},
                      {"icon": Icons.local_taxi, "label": "GrabCar"},
                      {"icon": Icons.delivery_dining, "label": "GrabFood"},
                    ]),

                    // Tab Finansial
                    ServicesGrid(services: [
                      {"icon": Icons.savings, "label": "Investasi"},
                      {"icon": Icons.security, "label": "Asuransi"},
                      {"icon": Icons.insights, "label": "Reksa Dana"},
                    ]),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}

// 🔹 Widget untuk icon + label (header OVO Cash)
class IconMenu extends StatelessWidget {
  final IconData icon;
  final String label;

  const IconMenu({super.key, required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(
          radius: 20,
          backgroundColor: Colors.white.withOpacity(0.3),
          child: Icon(icon, color: Colors.white),
        ),
        const SizedBox(height: 6),
        Text(
          label,
          style: const TextStyle(color: Colors.white, fontSize: 12),
        ),
      ],
    );
  }
}

// 🔹 Widget Grid untuk tab
class ServicesGrid extends StatelessWidget {
  final List<Map<String, dynamic>> services;

  const ServicesGrid({super.key, required this.services});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.8,
      ),
      itemCount: services.length,
      itemBuilder: (context, index) {
        return Column(
          children: [
            CircleAvatar(
              radius: 28,
              backgroundColor: Colors.white,
              child: Icon(
                services[index]["icon"],
                size: 28,
                color: Colors.white,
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
