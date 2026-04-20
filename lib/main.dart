// Entry point - wraps app in Riverpod ProviderScope
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Initialize Turkish locale data for date formatting
  await initializeDateFormatting('tr', null);
  runApp(
    ProviderScope(
      child: HaliSahaApp(),
    ),
  );
}
