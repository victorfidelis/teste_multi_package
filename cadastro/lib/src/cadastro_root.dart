import 'package:flutter/material.dart';
import 'pages/cadastro_home_page.dart';
import 'pages/clientes_page.dart';
import 'pages/fornecedores_page.dart';

class CadastroRoot extends StatelessWidget {
  const CadastroRoot({super.key});

  @override
  Widget build(BuildContext context) {
    return Navigator(
      initialRoute: '/',
      onGenerateRoute: (settings) {
        Widget page;

        switch (settings.name) {
          case '/':
            page = const CadastroHomePage();
            break;

          case '/clientes':
            page = const ClientesPage();
            break;

          case '/fornecedores':
            page = const FornecedoresPage();
            break;

          default:
            page = const CadastroHomePage();
        }

        return MaterialPageRoute(
          builder: (_) => page,
          settings: settings,
        );
      },
    );
  }
}