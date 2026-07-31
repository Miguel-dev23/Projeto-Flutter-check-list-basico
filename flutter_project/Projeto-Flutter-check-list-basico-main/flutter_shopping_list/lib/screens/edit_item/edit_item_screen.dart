import 'package:flutter/material.dart';

/// Tela para editar um item existente da lista de compras.
class EditItemScreen extends StatelessWidget {
  const EditItemScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Editar item'),
      ),
      body: const Center(
        child: Text('Edit Item Screen'),
      ),
    );
  }
}
