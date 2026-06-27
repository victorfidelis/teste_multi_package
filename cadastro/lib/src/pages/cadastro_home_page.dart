import 'package:flutter/material.dart';

class CadastroHomePage extends StatelessWidget {
  const CadastroHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Módulo Cadastro')),
      body: ListView(
        children: [
          ListTile(
            title: const Text('Clientes'),
            onTap: () {
              Navigator.of(context).pushNamed('/clientes');
            },
          ),
          ListTile(
            title: const Text('Fornecedores'),
            onTap: () {
              Navigator.of(context).pushNamed('/fornecedores');
            },
          ),
        ],
      ),
    );
  }
}
