import 'package:flutter/material.dart';
import 'package:principal/src/shell/state/tab_manager.dart';
import 'package:provider/provider.dart';

class ModulesTabs extends StatelessWidget {
  const ModulesTabs({super.key});

  @override
  Widget build(BuildContext context) {
    final tabManager = context.watch<TabManager>();

    if (tabManager.tabs.isEmpty) {
      return Container(
        height: 40,
        color: Colors.grey.shade300,
        alignment: Alignment.centerLeft,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: const Text('Nenhuma aba aberta'),
      );
    }

    return Container(
      height: 40,
      color: Colors.grey.shade300,
      alignment: Alignment.centerLeft,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: tabManager.tabs.map((tab) {
          final isSelected = tabManager.selectedTab == tab;

          return InkWell(
            onTap: () {
              tabManager.select(tab);
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              margin: const EdgeInsets.only(right: 2),
              color: isSelected ? Colors.white : Colors.grey.shade400,
              child: Row(
                children: [
                  Text(
                    tab.title,
                    style: TextStyle(
                      fontWeight: isSelected
                          ? FontWeight.bold
                          : FontWeight.normal,
                    ),
                  ),

                  const SizedBox(width: 8),

                  InkWell(
                    onTap: () {
                      tabManager.close(tab);
                    },
                    child: const Icon(Icons.close, size: 16),
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
