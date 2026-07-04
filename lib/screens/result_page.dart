import 'package:flutter/material.dart';

class ResultPage extends StatelessWidget {
  const ResultPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Menu Results")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _menuCard("Burger", "₹120", false),
            _menuCard("Veg Rice", "₹100", true),
            _menuCard("Chicken Biryani", "₹250", false),

            const Spacer(),

            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.orange.shade50,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text(
                "Summary: 2 Non-Veg • 1 Veg",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _menuCard(String name, String price, bool veg) {
    return Card(
      child: ListTile(
        leading: Icon(
          Icons.circle,
          color: veg ? Colors.green : Colors.red,
        ),
        title: Text(name),
        subtitle: Text(price),
      ),
    );
  }
}