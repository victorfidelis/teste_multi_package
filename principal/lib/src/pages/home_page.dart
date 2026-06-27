

import 'package:cadastro/cadastro.dart';
import 'package:erp_core/erp_core.dart';
import 'package:financeiro/financeiro.dart';
import 'package:flutter/material.dart';

final List<ErpModule> modules = [
  CadastroModule(),
  FinanceiroModule(),
];

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          spacing: 10,
          children: [
            const Text('Pacotes'),
            ElevatedButton(
              onPressed: () {
                final cadastro = CadastroModule();
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => cadastro.createRoot()),
                );
              },
              child: Text('Cadastro'),
            ),
            ElevatedButton(
              onPressed: () {
                final financeiro = FinanceiroModule();
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => financeiro.createRoot()),
                );
              },
              child: Text('Financeiro'),
            ),
          ],
        ),
      ),
    );
  }
}