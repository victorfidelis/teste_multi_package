import 'package:erp_core/erp_core.dart';
import 'package:flutter/material.dart';
import 'package:principal/src/shell/models/opened_tab.dart';

class TabManager extends ChangeNotifier {
  final List<OpenedTab> tabs = [];
  OpenedTab? selectedTab;
  int _counter = 0;

  int get selectedIndex {
    if (selectedTab == null) {
      return -1;
    }

    return tabs.indexOf(selectedTab!);
  }

  void open(ErpModule module) {
    _counter++;

    final tab = OpenedTab(
      id: '${module.id}_$_counter',
      module: module,
      title: '${module.title} $_counter',
    );

    tabs.add(tab);
    selectedTab = tab;

    notifyListeners();
  }

  void close(OpenedTab tab) {
    final index = tabs.indexOf(tab);

    tabs.remove(tab);

    if (tabs.isEmpty) {
      selectedTab = null;
    } else if (selectedTab == tab) {
      if (index >= tabs.length) {
        selectedTab = tabs.last;
      } else {
        selectedTab = tabs[index];
      }
    }

    notifyListeners();
  }

  void select(OpenedTab tab) {
    selectedTab = tab;
    notifyListeners();
  }
}
