import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:firebase_core/firebase_core.dart';

import 'task1_shop/models/cart_model.dart';
import 'task1_shop/pages/catalog_page.dart';
import 'task1_shop/pages/cart_page.dart';
import 'task2_chat/pages/login_page.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(
    ChangeNotifierProvider(
      create: (_) => CartModel(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Exercise 2',
      theme: ThemeData(
        primarySwatch: Colors.orange,
      ),
      home: const HomeMenuPage(),
      routes: {
        '/catalog': (_) => const CatalogPage(),
        '/cart': (_) => const CartPage(),
        '/chat-login': (_) => const LoginPage(),
      },
    );
  }
}

class HomeMenuPage extends StatelessWidget {
  const HomeMenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Exercise 2')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/catalog'),
              child: const Text('Task 1 - Shopping Cart'),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/chat-login'),
              child: const Text('Task 2 - Firebase Chat'),
            ),
          ],
        ),
      ),
    );
  }
}
