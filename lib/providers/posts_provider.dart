import 'dart:convert';
import 'package:blog_app/models/posts.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class PostsProvider with ChangeNotifier {
  bool loading = false;
  List<Post> posts = [];




  // api sey data fetch karni ka method
  Future<void> fetchPosts() async {
    try {
      loading = true;
      notifyListeners();

      final url = Uri.parse("https://dummyjson.com/posts");
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        final List postsJson = data["posts"];

        posts = postsJson.map((e) => Post.fromJson(e)).toList();
      } else {
        print("Failed: ${response.body}");
      }
    } catch (e) {
      print("Error fetching posts: $e");
    } finally {
      loading = false;
      notifyListeners();
    }
  }



  // post add karni kilye
  Future<void> addPost(String title, String body, List<String> tags) async {
    try {
      loading = true;
      notifyListeners();

      final url = Uri.parse("https://dummyjson.com/posts/add");
      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "title": title,
          "body": body,
          "tags": tags, // tags ek list chahiye
          "userId": 1,
        }),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = jsonDecode(response.body);

        // ✅ naye post ko object bana ke list me add karenge
        final newPost = Post.fromJson(data);
        posts.insert(0, newPost); // top pe add ho

        loading = false;
        notifyListeners();
      }
    } catch (e) {
      loading = false;
      notifyListeners();
      rethrow;
    }
  }

  // post update karni ka
 
  Future<void> updatePost(Post updatedPost) async {
    try {
      loading = true;
      notifyListeners();

      // API call for update (DummyJSON doesn't support real updates)
      final url = Uri.parse("https://dummyjson.com/posts/${updatedPost.id}");
      final response = await http.put(
        url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "title": updatedPost.title,
          "body": updatedPost.body,
          "tags": updatedPost.tags,
        }),
      );

      if (response.statusCode == 200) {
        // Update local posts list
        final index = posts.indexWhere((post) => post.id == updatedPost.id);
        if (index != -1) {
          posts[index] = updatedPost;
        }
      } else {
        throw Exception("Failed to update post: ${response.statusCode}");
      }
    } catch (e) {
      rethrow;
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  // post delete karni lilye
  Future<void> deletePost(int id) async {
    try {
      loading = true;
      notifyListeners();

      // Agar post API se aya hai (id <= 150 for dummyjson posts)
      if (id <= 150) {
        final url = Uri.parse("https://dummyjson.com/posts/$id");
        final response = await http.delete(url);

        if (response.statusCode == 200) {
          posts.removeWhere((post) => post.id == id);
          print("Post deleted from API successfully!");
        } else {
          print("Delete failed: ${response.body}");
        }
      } else {
        // Agar locally add kiya gaya hai
        posts.removeWhere((post) => post.id == id);
        print("Local post deleted successfully!");
      }
    } catch (e) {
      print("Error deleting post: $e");
    } finally {
      loading = false;
      notifyListeners();
    }
  }
}

 

/*
// post update karni ka
  Future<void> updatePost(int id, String newTitle, String newBody) async {
    try {
      loading = true;
      notifyListeners();

      final url = Uri.parse("https://dummyjson.com/posts/$id");
      final response = await http.put(
        url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "title": newTitle,
          "body": newBody,
        }),
      );

      if (response.statusCode == 200) {
        final updatedData = jsonDecode(response.body);
        final index = posts.indexWhere((post) => post.id == id);
        if (index != -1) {
          posts[index] = Post.fromJson(updatedData);
        }
        print("Post updated successfully!");
      } else {
        print("Update failed: ${response.body}");
      }
    } catch (e) {
      print("Error updating post: $e");
    } finally {
      loading = false;
      notifyListeners();
    }
  }




*/