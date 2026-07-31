import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Callback invocado ao salvar o formulário.
typedef ItemFormSubmit = void Function(String name, int quantity);

/// Formulário reutilizável para adicionar ou editar itens da lista.
class ItemForm extends StatefulWidget {
  const ItemForm({
    super.key,
    this.initialName,
    this.initialQuantity,
    required this.onSubmit,
    this.submitLabel = 'Salvar',
  });

  final String? initialName;
  final int? initialQuantity;
  final ItemFormSubmit onSubmit;
  final String submitLabel;

  @override
  State<ItemForm> createState() => _ItemFormState();
}

class _ItemFormState extends State<ItemForm> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _quantityController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.initialName ?? '');
    _quantityController = TextEditingController(
      text: (widget.initialQuantity ?? 1).toString(),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _quantityController.dispose();
    super.dispose();
  }

  void _handleSubmit() {
    if (!_formKey.currentState!.validate()) return;
    final name = _nameController.text.trim();
    final quantity = int.parse(_quantityController.text.trim());
    widget.onSubmit(name, quantity);
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextFormField(
            controller: _nameController,
            textInputAction: TextInputAction.next,
            textCapitalization: TextCapitalization.sentences,
            decoration: const InputDecoration(
              labelText: 'Nome do produto',
              hintText: 'Ex.: Arroz',
              prefixIcon: Icon(Icons.shopping_basket_outlined),
            ),
            validator: (value) {
              final text = value?.trim() ?? '';
              if (text.isEmpty) {
                return 'Informe o nome do produto';
              }
              return null;
            },
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: _quantityController,
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            textInputAction: TextInputAction.done,
            onFieldSubmitted: (_) => _handleSubmit(),
            decoration: const InputDecoration(
              labelText: 'Quantidade',
              hintText: 'Ex.: 2',
              prefixIcon: Icon(Icons.numbers),
            ),
            validator: (value) {
              final text = value?.trim() ?? '';
              if (text.isEmpty) {
                return 'Informe a quantidade';
              }
              final parsed = int.tryParse(text);
              if (parsed == null || parsed <= 0) {
                return 'Quantidade deve ser maior que zero';
              }
              return null;
            },
          ),
          const SizedBox(height: 24),
          FilledButton.icon(
            onPressed: _handleSubmit,
            icon: const Icon(Icons.check),
            label: Text(widget.submitLabel),
          ),
        ],
      ),
    );
  }
}
