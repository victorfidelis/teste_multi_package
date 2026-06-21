import 'package:flutter/material.dart';

import 'clientes_page.dart';
import 'fornecedores_page.dart';

class CadastroHomePage extends StatelessWidget {
  const CadastroHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Módulo Cadastro'),
      ),
      body: ListView(
        children: [
          ListTile(
            title: const Text('Clientes'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const ClientesPage(),
                ),
              );
            },
          ),
          ListTile(
            title: const Text('Fornecedores'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const FornecedoresPage(),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}