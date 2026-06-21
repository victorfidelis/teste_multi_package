import 'package:flutter/material.dart';

import 'contas_pagar_page.dart';
import 'contas_receber_page.dart';

class FinanceiroHomePage extends StatelessWidget {
  const FinanceiroHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Módulo Financeiro'),
      ),
      body: ListView(
        children: [
          ListTile(
            title: const Text('Contas a Receber'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const ContasReceberPage(),
                ),
              );
            },
          ),
          ListTile(
            title: const Text('Contas a Pagar'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const ContasPagarPage(),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}