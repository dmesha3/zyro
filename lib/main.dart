import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zyro/src/app/zyro_app.dart';
import 'package:zyro/src/core/constants/app_strings.dart';

const appFlavor = String.fromEnvironment('appFlavor', defaultValue: 'development');

void main() {
  if (appFlavor == 'production') {
    AppStrings.baseUrl = 'https://www.zyro.go/api/v1/';
  }
  runApp(const ProviderScope(child: ZyroApp()));
}
