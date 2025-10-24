// lib/screens/posts_list_screen.dart
import 'package:flutter/material.dart';
import '../services/api_service.dart';
import 'post_detail_screen.dart';

class PostsListScreen extends StatefulWidget {
  const PostsListScreen({super.key});

  @override
  State<PostsListScreen> createState() => _PostsListScreenState();
}

class _PostsListScreenState extends State<PostsListScreen> {
  final ApiService _api = ApiService();
  bool _loading = false;
  String? _error;
  List<dynamic> _posts = [];

  @override
  void initState() {
    super.initState();
    _loadPosts();
  }

  Future<void> _loadPosts() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final data = await _api.fetchPosts();
      setState(() {
        _posts = data;
      });
    } catch (e) {
      setState(() {
        _error = e.toString();
      });
    } finally {
      setState(() {
        _loading = false;
      });
    }
  }

  Widget _buildBody() {
    if (_loading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_error != null) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Error: $_error', textAlign: TextAlign.center),
            const SizedBox(height: 12),
            ElevatedButton(onPressed: _loadPosts, child: const Text('Retry')),
          ],
        ),
      );
    }
    // show list
    return ListView.separated(
      itemCount: _posts.length,
      separatorBuilder: (_, __) => const Divider(height: 1),
      itemBuilder: (ctx, i) {
        final post = _posts[i] as Map<String, dynamic>;
        final title = post['title'] ?? '(no title)';
        return ListTile(
          title: Text(title.toString()),
          subtitle: Text('Post id: ${post['id']}'),
          onTap: () {
            // Navigate to details, pass the whole post map
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => PostDetailScreen(post: post),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Posts (jsonplaceholder)'),
        actions: [
          IconButton(
            tooltip: 'Create Post (POST)',
            onPressed: () => Navigator.pushNamed(context, '/create'),
            icon: const Icon(Icons.add),
          ),
          IconButton(
            tooltip: 'Currency (CBU)',
            onPressed: () => Navigator.pushNamed(context, '/currency'),
            icon: const Icon(Icons.monetization_on),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _loadPosts,
        child: _buildBody(),
      ),
    );
  }
}
