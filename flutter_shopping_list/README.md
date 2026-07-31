# Lista de Compras — Flutter

Aplicativo Flutter de Lista de Compras com dados **em memória** (sem backend, sem banco, sem persistência).

## Como executar

```bash
flutter pub get
flutter run
```

Requisitos: Flutter SDK >= 3.19 / Dart >= 3.3.

## Funcionalidades

- Visualizar todos os itens (nome, quantidade, status Comprado/Pendente).
- Adicionar novo item (nome + quantidade).
- Editar item existente.
- Marcar como comprado via `Checkbox` — UI atualiza imediatamente.
- Excluir item com `AlertDialog` de confirmação.
- Estado vazio com mensagem e botão para adicionar o primeiro item.

## Dados iniciais (mock)

| Nome     | Quantidade | Status    |
| -------- | ---------- | --------- |
| Arroz    | 2          | Pendente  |
| Feijão   | 1          | Comprado  |
| Macarrão | 3          | Pendente  |

## Estrutura

```
lib/
├── main.dart
├── core/theme/app_theme.dart
├── models/shopping_item.dart
├── controllers/shopping_controller.dart
├── repositories/shopping_repository.dart
├── screens/
│   ├── home/home_screen.dart
│   ├── add_item/add_item_screen.dart
│   └── edit_item/edit_item_screen.dart
└── widgets/
    ├── shopping_card.dart
    ├── item_form.dart
    └── empty_list.dart
```

## Arquitetura

- **Model** (`ShoppingItem`): imutável, com `copyWith`.
- **Controller** (`ShoppingController`): `ChangeNotifier` com CRUD em memória + toggle.
- **Screens**: `HomeScreen` cria o controller e o injeta em `AddItemScreen` / `EditItemScreen`.
- **Widgets** reutilizáveis: `ItemForm` (formulário), `ShoppingCard` (item), `EmptyList` (estado vazio).
- **Theme**: Material Design 3, primária `#2E7D32`, secundária `#66BB6A`.
- **Repository**: interface abstrata pronta para futura integração com backend (nenhuma implementação concreta é utilizada — os dados vivem apenas em memória no controller).
