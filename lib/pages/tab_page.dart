import 'package:flutter/material.dart';

class TabPage extends StatelessWidget {
  const TabPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text("3 Tabs App"),
          bottom: const TabBar(
            tabs: [
              Tab(text: "Tab 1"),
              Tab(text: "Tab 2"),
              Tab(text: "Tab 3"),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            TabContent(title: "เนื้อหา Tab 1"),
            TabContent(title: "เนื้อหา Tab 2"),
            TabContent(title: "เนื้อหา Tab 3"),
          ],
        ),
      ),
    );
  }
}

class TabContent extends StatelessWidget {
  final String title;
  const TabContent({required this.title});

  @override
  Widget build(BuildContext context) {
    // รายชื่อรถแบบสุ่ม 100 รายการ
    final List<String> cars = [
      "Toyota", "Honda", "Nissan", "Mazda", "Mitsubishi", "Subaru", "Suzuki",
      "Ford", "Chevrolet", "BMW", "Mercedes-Benz", "Audi", "Volkswagen", "Kia",
      "Hyundai", "Lexus", "Porsche", "Jaguar", "Land Rover", "Tesla",
      "Alfa Romeo", "Fiat", "Peugeot", "Renault", "Citroen", "Volvo", "Mini",
      "Infiniti", "Acura", "Chrysler", "Dodge", "Jeep", "Ram", "GMC", "Buick",
      "Cadillac", "Lincoln", "Maserati", "Ferrari", "Lamborghini", "Bentley",
      "Rolls-Royce", "Bugatti", "McLaren", "Pagani", "Aston Martin", "Genesis",
      "Hummer", "Seat", "Skoda", "Opel", "Isuzu", "Mahindra", "Tata", "Holden",
      "Proton", "Perodua", "Great Wall", "Geely", "Chery", "Dongfeng", "Foton",
      "Haval", "MG", "BYD", "BAIC", "Wuling", "Peugeot", "Renault", "Smart",
      "Saab", "Rover", "Daewoo", "SsangYong", "Daihatsu", "Infiniti", "Lincoln",
      "Pontiac", "Suzuki", "Scion", "Saturn", "Mercury", "Oldsmobile", "Delorean",
      "Packard", "Studebaker", "Bugatti", "Koenigsegg", "Zenvo", "Lotus", "Morgan",
      "Caterham", "Vector", "Spyker", "Lucid", "Rivian", "Polestar", "Fisker",
      "Nio", "XPeng", "Li Auto", "BYD"
    ];

    return SingleChildScrollView(
      child: Column(
        children: List.generate(
          100,
          (index) => ListTile(
            title: Text("$title - ${cars[index % cars.length]} #${index + 1}"),
          ),
        ),
      ),
    );
  }
}
