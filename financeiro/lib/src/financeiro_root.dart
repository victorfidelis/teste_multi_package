import 'package:flutter/material.dart';
import 'pages/contas_pagar_page.dart';
import 'pages/contas_receber_page.dart';
import 'pages/financeiro_home_page.dart';

class FinanceiroRoot extends StatelessWidget {
  const FinanceiroRoot({super.key});

  @override
  Widget build(BuildContext context) {
    return Navigator(
      initialRoute: '/',
      onGenerateRoute: (settings) {
        Widget page;

        switch (settings.name) {
          case '/':
            page = const FinanceiroHomePage();
            break;

          case '/contas-receber':
            page = const ContasReceberPage();
            break;

          case '/contas-pagar':
            page = const ContasPagarPage();
            break;

          default:
            page = const FinanceiroHomePage();
        }

        return MaterialPageRoute(builder: (_) => page, settings: settings);
      },
    );
  }
}
