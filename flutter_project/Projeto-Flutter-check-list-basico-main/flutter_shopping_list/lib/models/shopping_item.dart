/// Modelo que representa um item da lista de compras.
class ShoppingItem {
  final String id;
  final String name;
  final int quantity;
  final bool isChecked;

  const ShoppingItem({
    required this.id,
    required this.name,
    this.quantity = 1,
    this.isChecked = false,
  });
}
