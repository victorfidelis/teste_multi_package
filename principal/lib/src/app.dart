import 'package:flutter/material.dart';
import 'package:principal/src/shell/state/tab_manager.dart';
import 'package:provider/provider.dart';
import 'shell/shell_page.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => TabManager(),
      child: MaterialApp(
        title: 'ERP',
        debugShowCheckedModeBanner: false,
        home: const ShellPage(),
      ),
    );
  }
}
