import 'package:cadastro/cadastro.dart';
import 'package:financeiro/financeiro.dart';
import 'package:flutter/material.dart';

class TopMenu extends StatelessWidget {
  const TopMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.blueGrey,
      padding: const EdgeInsets.all(8),
      child: Row(
        children: [
          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => CadastroModule().createRoot(),
                ),
              );
            },
            child: const Text("Cadastro"),
          ),
          const SizedBox(width: 10),
          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => FinanceiroModule().createRoot(),
                ),
              );
            },
            child: const Text("Financeiro"),
          ),
        ],
      ),
    );
  }
}
