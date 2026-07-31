import 'package:flutter/material.dart';

/// Card visual para representar um item da lista de compras.
class ShoppingCard extends StatelessWidget {
  const ShoppingCard({super.key});

  @override
  Widget build(BuildContext context) {
    return const Card(
      child: ListTile(
        title: Text('Shopping Card'),
      ),
    );
  }
}
