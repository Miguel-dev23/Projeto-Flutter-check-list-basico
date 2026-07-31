import 'package:flutter/material.dart';

import '../../controllers/shopping_controller.dart';
import '../../models/shopping_item.dart';
import '../../widgets/empty_list.dart';
import '../../widgets/shopping_card.dart';
import '../add_item/add_item_screen.dart';
import '../edit_item/edit_item_screen.dart';

/// Tela inicial da lista de compras.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ShoppingController _controller = ShoppingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _navigateToAdd() async {
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => AddItemScreen(controller: _controller),
      ),
    );
  }

  Future<void> _navigateToEdit(ShoppingItem item) async {
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => EditItemScreen(controller: _controller, item: item),
      ),
    );
  }

  Future<void> _confirmDelete(ShoppingItem item) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Excluir item'),
          content: Text(
            'Deseja realmente excluir "${item.name}" da lista?',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: const Text('Cancelar'),
            ),
            FilledButton.tonal(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: const Text('Excluir'),
            ),
          ],
        );
      },
    );

    if (confirmed == true) {
      _controller.removeItem(item.id);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lista de Compras'),
      ),
      body: SafeArea(
        child: ListenableBuilder(
          listenable: _controller,
          builder: (context, _) {
            final items = _controller.items;

            if (items.isEmpty) {
              return EmptyList(onAdd: _navigateToAdd);
            }

            return ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: 8),
              itemCount: items.length,
              itemBuilder: (context, index) {
                final item = items[index];
                return ShoppingCard(
                  item: item,
                  onToggle: (_) => _controller.togglePurchased(item.id),
                  onEdit: () => _navigateToEdit(item),
                  onDelete: () => _confirmDelete(item),
                );
              },
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _navigateToAdd,
        icon: const Icon(Icons.add),
        label: const Text('Adicionar'),
      ),
    );
  }
}
