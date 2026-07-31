import 'package:flutter/foundation.dart';

import '../models/shopping_item.dart';

/// Controlador responsável pela lógica da lista de compras.
///
/// A implementação será adicionada futuramente.
class ShoppingController extends ChangeNotifier {
  final List<ShoppingItem> _items = [];

  List<ShoppingItem> get items => List.unmodifiable(_items);

  void addItem(ShoppingItem item) {
    // TODO: implementar
  }

  void updateItem(ShoppingItem item) {
    // TODO: implementar
  }

  void removeItem(String id) {
    // TODO: implementar
  }

  void toggleChecked(String id) {
    // TODO: implementar
  }
}
