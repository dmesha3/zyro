import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zyro/src/app/zyro_app.dart';

void main() {
  runApp(const ProviderScope(child: ZyroApp()));
}
