import 'package:flutter/material.dart';

import '../../controllers/shopping_controller.dart';
import '../../widgets/item_form.dart';

/// Tela para adicionar um novo item à lista de compras.
class AddItemScreen extends StatelessWidget {
  const AddItemScreen({super.key, required this.controller});

  final ShoppingController controller;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Adicionar item'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: ItemForm(
            submitLabel: 'Salvar',
            onSubmit: (name, quantity) {
              controller.addItem(name: name, quantity: quantity);
              Navigator.of(context).pop();
            },
          ),
        ),
      ),
    );
  }
}
