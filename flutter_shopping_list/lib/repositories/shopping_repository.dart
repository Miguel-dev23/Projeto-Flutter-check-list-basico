import '../models/shopping_item.dart';

/// Contrato de repositório para acessar/persistir os itens da lista.
///
/// Nenhuma persistência é utilizada nesta versão do aplicativo — os
/// dados vivem apenas em memória no [ShoppingController]. Esta
/// abstração existe para facilitar uma futura integração com backend
/// ou armazenamento local sem alterar as camadas superiores.
abstract class ShoppingRepository {
  Future<List<ShoppingItem>> getAll();
  Future<void> add(ShoppingItem item);
  Future<void> update(ShoppingItem item);
  Future<void> delete(String id);
}
