import 'package:flutter/material.dart';
import 'shell/shell_page.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ERP',
      debugShowCheckedModeBanner: false,
      home: const ShellPage(),
    );
  }
}