// lib/storage/posts_storage.dart
import 'dart:convert';
import 'package:blog_app/models/posts.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class PostsStorage {
  static const FlutterSecureStorage _storage = FlutterSecureStorage();

  static Future<void> savePosts(List<Post> posts) async {
    final String jsonPosts = jsonEncode(
      posts.map((post) => post.toJson()).toList(),
    );
    await _storage.write(key: "posts", value: jsonPosts);
  }

  static Future<List<Post>> loadPosts() async {
    final String? data = await _storage.read(key: "posts");
    if (data != null) {
      final List decoded = jsonDecode(data);
      return decoded.map((e) => Post.fromJson(e)).toList();
    }
    return [];
  }

  static Future<void> deletePosts() async {
    await _storage.delete(key: "posts");
  }
}
