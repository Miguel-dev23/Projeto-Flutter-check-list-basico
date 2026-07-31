import 'package:flutter/material.dart';

/// Tela para adicionar um novo item à lista de compras.
class AddItemScreen extends StatelessWidget {
  const AddItemScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Adicionar item'),
      ),
      body: const Center(
        child: Text('Add Item Screen'),
      ),
    );
  }
}
