import 'package:erp_core/erp_core.dart';
import 'package:flutter/material.dart';

class OpenedTab {
  final String id;
  final ErpModule module;
  final String title;
  Widget? _root;

  OpenedTab({required this.id, required this.module, required this.title});

  Widget get root => _root ??= module.createRoot();
}
