import 'package:flutter/material.dart';

class MenuCard extends StatelessWidget {
  final String name;
  final String price;
  final bool isVeg;

  const MenuCard({
    super.key,
    required this.name,
    required this.price,
    required this.isVeg,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(name),
        subtitle: Text(price),
        trailing: Icon(
          Icons.circle,
          color: isVeg ? Colors.green : Colors.red,
        ),
      ),
    );
  }
}