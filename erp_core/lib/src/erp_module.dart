

import 'package:flutter/material.dart';

abstract class ErpModule {

  String get id;

  String get title;

  Widget createRoot();
}