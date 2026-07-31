import 'package:flutter/foundation.dart';

import '../models/shopping_item.dart';

/// Controlador responsável pela lógica da lista de compras.
///
/// Mantém os dados em memória e notifica os ouvintes sempre que a
/// lista sofre alterações. Está preparado para, no futuro, delegar a
/// persistência a um repositório sem alterar sua API pública.
class ShoppingController extends ChangeNotifier {
  ShoppingController() {
    _seedMockData();
  }

  final List<ShoppingItem> _items = [];
  int _idCounter = 0;

  List<ShoppingItem> get items => List.unmodifiable(_items);

  bool get isEmpty => _items.isEmpty;

  String _generateId() {
    _idCounter++;
    return 'item_$_idCounter';
  }

  void _seedMockData() {
    _items.addAll([
      ShoppingItem(id: _generateId(), name: 'Arroz', quantity: 2),
      ShoppingItem(id: _generateId(), name: 'Feijão', quantity: 1, isPurchased: true),
      ShoppingItem(id: _generateId(), name: 'Macarrão', quantity: 3),
    ]);
  }

  void addItem({required String name, required int quantity}) {
    _items.add(
      ShoppingItem(
        id: _generateId(),
        name: name,
        quantity: quantity,
      ),
    );
    notifyListeners();
  }

  void updateItem({
    required String id,
    required String name,
    required int quantity,
  }) {
    final index = _items.indexWhere((item) => item.id == id);
    if (index == -1) return;
    _items[index] = _items[index].copyWith(name: name, quantity: quantity);
    notifyListeners();
  }

  void removeItem(String id) {
    _items.removeWhere((item) => item.id == id);
    notifyListeners();
  }

  void togglePurchased(String id) {
    final index = _items.indexWhere((item) => item.id == id);
    if (index == -1) return;
    final current = _items[index];
    _items[index] = current.copyWith(isPurchased: !current.isPurchased);
    notifyListeners();
  }
}
