// lib/screens/post_detail_screen.dart
import 'package:flutter/material.dart';

class PostDetailScreen extends StatelessWidget {
  final Map<String, dynamic> post;
  const PostDetailScreen({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    final title = post['title'] ?? '(no title)';
    final body = post['body'] ?? '(no body)';
    return Scaffold(
      appBar: AppBar(
        title: const Text('Post Details'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title.toString(), style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 12),
            Text(body.toString()),
          ],
        ),
      ),
    );
  }
}
