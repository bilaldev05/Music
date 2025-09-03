import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'screens/songs_screen.dart';
import 'services/api_service.dart';

void main() {
  runApp(const ProviderScope(child: MyApp()));
}

final apiServiceProvider = Provider<ApiService>((ref) {
  return ApiService();
});

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Songs API Demo',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const SongsScreen(),
    );
  }
}
