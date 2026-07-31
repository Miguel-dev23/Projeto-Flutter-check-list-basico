# Flutter Shopping List

Estrutura inicial de um aplicativo de Lista de Compras em Flutter, seguindo boas práticas de organização por camadas (models, controllers, repositories, screens, widgets, services e core).

Nenhuma lógica de negócio, backend, banco de dados ou API foi implementada — apenas os esqueletos das classes para que o projeto compile.

## Estrutura

```
lib/
├── main.dart
├── core/
│   ├── theme/
│   │   └── app_theme.dart
│   ├── constants/
│   └── widgets/
├── models/
│   └── shopping_item.dart
├── controllers/
│   └── shopping_controller.dart
├── screens/
│   ├── home/
│   │   └── home_screen.dart
│   ├── add_item/
│   │   └── add_item_screen.dart
│   └── edit_item/
│       └── edit_item_screen.dart
├── widgets/
│   ├── shopping_card.dart
│   ├── empty_list.dart
│   └── item_form.dart
├── repositories/
│   └── shopping_repository.dart
└── services/
```

## Como executar localmente

```bash
flutter pub get
flutter run
```

## Requisitos

- Flutter SDK >= 3.19
- Dart SDK >= 3.3

## Próximos passos

- Implementar a lógica no `ShoppingController`.
- Definir a fonte de dados no `ShoppingRepository` (local ou remoto).
- Popular as telas (`home`, `add_item`, `edit_item`) e widgets reutilizáveis.
- Integrar com backend/API dentro de `services/`.
