import 'package:flutter/material.dart';

import 'widgets/content_area.dart';
import 'widgets/modules_tabs.dart';
import 'widgets/top_menu.dart';

class ShellPage extends StatelessWidget {
  const ShellPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: const [
          TopMenu(),
          ModulesTabs(),
          Expanded(
            child: ContentArea(),
          ),
        ],
      ),
    );
  }
}