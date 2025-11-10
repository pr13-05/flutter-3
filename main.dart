import 'package:flutter/material.dart';

void main() {
  runApp(const SmartAgricultureApp());
}

class SmartAgricultureApp extends StatelessWidget {
  const SmartAgricultureApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SmartAgriListView(),
    );
  }
}

class SmartAgriListView extends StatelessWidget {
  const SmartAgriListView({super.key});

  final List<Map<String, dynamic>> agriProducts = const [
    {
      'name': 'Soil Moisture Sensor',
      'price': '₹1,800.00',
      'quantity': 15,
    },
    {
      'name': 'Irrigation Controller Kit',
      'price': '₹3,200.00',
      'quantity': 8,
    },
    {
      'name': 'Fertilizer Sprayer Drone',
      'price': '₹25,000.00',
      'quantity': 5,
    },
    {
      'name': 'Automatic Water Pump',
      'price': '₹4,500.00',
      'quantity': 10,
    },
    {
      'name': 'Weather Monitoring Device',
      'price': '₹6,850.00',
      'quantity': 7,
    },
    {
      'name': 'Solar Powered Irrigation',
      'price': '₹15,000.00',
      'quantity': 4,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F8E9),
      appBar: AppBar(
        backgroundColor: Colors.green.shade600,
        title: const Text(
          "Smart Agriculture Tools",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 22,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: agriProducts.length,
        itemBuilder: (context, index) {
          final product = agriProducts[index];
          return Card(
            color: Colors.white,
            margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            elevation: 3,
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.green.shade300,
                child: Text(
                  product['name'][0], // First letter of product
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              title: Text(
                product['name'],
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
              subtitle: Text(
                '${product['price']}, Quantity: ${product['quantity']}',
                style: const TextStyle(
                  fontSize: 15,
                  color: Colors.black54,
                ),
              ),
              trailing: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20)),
                ),
                child: const Text(
                  "Order More",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
