import 'package:flutter/material.dart';
import 'package:principal/src/shell/state/tab_manager.dart';
import 'package:provider/provider.dart';

class ContentArea extends StatelessWidget {
  const ContentArea({super.key});

  @override
  Widget build(BuildContext context) {
    final tabManager = context.watch<TabManager>();

    if (tabManager.tabs.isEmpty || tabManager.selectedTab == null) {
      return Container(
        color: Colors.grey.shade100,
        alignment: Alignment.center,
        child: const Text('Nenhum módulo aberto.'),
      );
    }

    return IndexedStack(
      index: tabManager.selectedIndex,
      children: tabManager.tabs.map((tab) {
        return tab.root;
      }).toList(),
    );
  }
}
