import 'package:cadastro/src/cadastro_root.dart';
import 'package:erp_core/erp_core.dart';
import 'package:flutter/material.dart';

class CadastroModule implements ErpModule {

  @override
  String get id => "cadastro";

  @override
  String get title => "Cadastro";

  @override
  Widget createRoot() {
    return const CadastroRoot();
  }
}