import 'package:flutter/material.dart';
import 'package:smart_assistant_app/app.dart';
import 'package:smart_assistant_app/data/services/local_storage_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final localStorageService = LocalStorageService();
  await localStorageService.init();
  runApp(SmartAssistantApp(localStorageService: localStorageService));
}