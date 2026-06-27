import 'package:erp_core/erp_core.dart';
import 'package:financeiro/src/pages/financeiro_home_page.dart';
import 'package:flutter/material.dart';

class FinanceiroModule implements ErpModule {

  @override
  String get id => "financeiro";

  @override
  String get title => "Financeiro";

  @override
  Widget createRoot() {
    return const FinanceiroHomePage();
  }

}