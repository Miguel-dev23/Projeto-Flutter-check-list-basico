import 'package:flutter/material.dart';

/// Tela inicial da lista de compras.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lista de Compras'),
      ),
      body: const Center(
        child: Text('Home Screen'),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // TODO: navegar para AddItemScreen
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
