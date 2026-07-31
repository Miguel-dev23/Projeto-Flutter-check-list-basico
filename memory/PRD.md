# PRD — Lista de Compras (Flutter)

## Objetivo
Aplicativo Flutter (frontend puro, sem backend/persistência) de Lista de Compras, dados em memória via `ChangeNotifier`.

## Funcionalidades
- Listagem de itens (nome, quantidade, status Comprado/Pendente).
- Adicionar item (nome + quantidade) e voltar para a Home.
- Editar item existente.
- Marcar/desmarcar como comprado (Checkbox) com atualização imediata.
- Excluir item com AlertDialog de confirmação.
- Estado vazio: mensagem "Nenhum item cadastrado." + botão para adicionar o primeiro item.
- Dados mock iniciais: Arroz (2, Pendente), Feijão (1, Comprado), Macarrão (3, Pendente).

## Restrições
- Sem backend, banco de dados, API REST, Firebase, SQLite, Hive.
- Sem autenticação ou cadastro.
- Sem persistência — apenas listas em memória.
- Estrutura de pastas / nomes de arquivos existentes NÃO alterada.

## Stack
- Flutter >= 3.19 / Dart >= 3.3
- Material Design 3
- Cores: primária `#2E7D32`, secundária `#66BB6A`

## Arquivos implementados
- `lib/main.dart` — MaterialApp + tema + HomeScreen
- `lib/core/theme/app_theme.dart` — Tema M3 light/dark
- `lib/models/shopping_item.dart` — Model imutável (id, name, quantity, isPurchased)
- `lib/controllers/shopping_controller.dart` — ChangeNotifier + CRUD + toggle + seed mock
- `lib/repositories/shopping_repository.dart` — Abstract (preparado para futura integração)
- `lib/screens/home/home_screen.dart` — AppBar, ListView, FAB, ListenableBuilder
- `lib/screens/add_item/add_item_screen.dart` — Reutiliza ItemForm, adiciona e volta
- `lib/screens/edit_item/edit_item_screen.dart` — Reutiliza ItemForm, atualiza e volta
- `lib/widgets/item_form.dart` — Formulário reutilizável (nome + quantidade + validação)
- `lib/widgets/shopping_card.dart` — Card com checkbox, editar, excluir
- `lib/widgets/empty_list.dart` — Estado vazio com CTA

## Entrega
Projeto disponível em `/app/flutter_shopping_list/` e empacotado em `/app/flutter_shopping_list.zip`.
