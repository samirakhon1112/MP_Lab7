// lib/main.dart
import 'package:flutter/material.dart';
import 'screens/posts_list_screen.dart';
import 'screens/create_post_screen.dart';
import 'screens/currency_screen.dart';
import 'screens/post_detail_screen.dart';

void main() {
  runApp(const ApiLabApp());
}

class ApiLabApp extends StatelessWidget {
  const ApiLabApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'API Lab',
      initialRoute: '/',
      routes: {
        '/': (ctx) => const PostsListScreen(),
        '/create': (ctx) => const CreatePostScreen(),
        '/currency': (ctx) => const CurrencyScreen(),
        // post details will be pushed with Navigator.push (with args)
      },
      theme: ThemeData(primarySwatch: Colors.blue),
    );
  }
}
