import 'package:flutter/material.dart';

class FinanceiroHomePage extends StatelessWidget {
  const FinanceiroHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Módulo Financeiro')),
      body: ListView(
        children: [
          ListTile(
            title: const Text('Contas a Receber'),
            onTap: () {
              Navigator.of(context).pushNamed('/contas-receber');
            },
          ),
          ListTile(
            title: const Text('Contas a Pagar'),
            onTap: () {
              Navigator.of(context).pushNamed('/contas-pagar');
            },
          ),
        ],
      ),
    );
  }
}
