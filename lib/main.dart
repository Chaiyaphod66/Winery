import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'home_screen.dart';
import 'providers/wine_provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => WineProvider(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'โรงบ่มไวน์ของฉัน 🍷',
        theme: ThemeData(
          colorSchemeSeed: const Color(0xFF7E57C2),
          useMaterial3: true,
          fontFamily: 'Kanit',
        ),
        home: const HomeScreen(),
      ),
    );
  }
}
