import 'package:erp_core/erp_core.dart';
import 'package:flutter/material.dart';
import 'pages/cadastro_home_page.dart';

class CadastroModule implements ErpModule {

  @override
  String get id => "cadastro";

  @override
  String get title => "Cadastro";

  @override
  Widget createRoot() {
    return const CadastroHomePage();
  }
}