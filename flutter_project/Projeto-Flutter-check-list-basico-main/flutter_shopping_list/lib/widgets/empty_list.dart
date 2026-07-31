import 'package:flutter/material.dart';

/// Widget exibido quando a lista de compras está vazia.
class EmptyList extends StatelessWidget {
  const EmptyList({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text('Empty List'),
    );
  }
}
