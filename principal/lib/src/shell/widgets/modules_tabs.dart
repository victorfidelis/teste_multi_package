import 'package:flutter/material.dart';

class ModulesTabs extends StatelessWidget {
  const ModulesTabs({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40,
      color: Colors.grey.shade300,
      alignment: Alignment.centerLeft,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: const Text("Abas abertas"),
    );
  }
}
