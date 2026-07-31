/// Modelo que representa um item da lista de compras.
class ShoppingItem {
  final String id;
  final String name;
  final int quantity;
  final bool isPurchased;

  const ShoppingItem({
    required this.id,
    required this.name,
    this.quantity = 1,
    this.isPurchased = false,
  });

  ShoppingItem copyWith({
    String? id,
    String? name,
    int? quantity,
    bool? isPurchased,
  }) {
    return ShoppingItem(
      id: id ?? this.id,
      name: name ?? this.name,
      quantity: quantity ?? this.quantity,
      isPurchased: isPurchased ?? this.isPurchased,
    );
  }
}
