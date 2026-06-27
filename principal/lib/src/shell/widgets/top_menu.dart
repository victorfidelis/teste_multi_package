import 'package:cadastro/cadastro.dart';
import 'package:financeiro/financeiro.dart';
import 'package:flutter/material.dart';
import 'package:principal/src/shell/state/tab_manager.dart';
import 'package:provider/provider.dart';

class TopMenu extends StatelessWidget {
  const TopMenu({super.key});

  @override
  Widget build(BuildContext context) {
    final tabManager = context.read<TabManager>();

    return Container(
      color: Colors.blueGrey,
      padding: const EdgeInsets.all(8),
      child: Row(
        children: [
          ElevatedButton(
            onPressed: () {
              tabManager.open(CadastroModule());
            },
            child: const Text("Cadastro"),
          ),
          const SizedBox(width: 10),
          ElevatedButton(
            onPressed: () {
              tabManager.open(FinanceiroModule());
            },
            child: const Text("Financeiro"),
          ),
        ],
      ),
    );
  }
}
