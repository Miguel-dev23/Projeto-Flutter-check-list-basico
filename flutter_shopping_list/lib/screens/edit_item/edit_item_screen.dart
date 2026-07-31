import 'package:flutter/material.dart';

import '../../controllers/shopping_controller.dart';
import '../../models/shopping_item.dart';
import '../../widgets/item_form.dart';

/// Tela para editar um item existente da lista de compras.
class EditItemScreen extends StatelessWidget {
  const EditItemScreen({
    super.key,
    required this.controller,
    required this.item,
  });

  final ShoppingController controller;
  final ShoppingItem item;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Editar item'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: ItemForm(
            initialName: item.name,
            initialQuantity: item.quantity,
            submitLabel: 'Atualizar',
            onSubmit: (name, quantity) {
              controller.updateItem(
                id: item.id,
                name: name,
                quantity: quantity,
              );
              Navigator.of(context).pop();
            },
          ),
        ),
      ),
    );
  }
}
