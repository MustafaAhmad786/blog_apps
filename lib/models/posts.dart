// models/post.dart
class Post {
  final int id;
  final String title;
  final String body;
  final List<String> tags;
  final int likes;
  final int dislikes;
  final int views;
  // bool isFavorite;

  Post({
    // this.isFavorite = false,
    required this.id,
    required this.title,
    required this.body,
    required this.tags,
    required this.likes,
    required this.dislikes,
    required this.views,
  });

  factory Post.fromJson(Map<String, dynamic> json) {
    return Post(
      // isFavorite: json["isFavorite"] ?? false, // local use ke liye
      id: json["id"] ?? 0,
      title: json["title"] ?? "",
      body: json["body"] ?? "",
      tags: json["tags"] != null ? List<String>.from(json["tags"]) : [],
      likes: json["likes"] ?? 0, // ✅ default 0
      dislikes: json["dislikes"] ?? 0, // ✅ default 0
      views: json["views"] ?? 0, // ✅ default 0
    );
  }
  Map<String, dynamic> toJson() {
    return {
      // "isFavorite": isFavorite, // local use ke liye
      "id": id,
      "title": title,
      "body": body,
      "tags": tags, // already List<String> hai
      "likes": likes,
      "dislikes": dislikes,
      "views": views,
    };
  }
}





















































// import 'package:flutter/material.dart';


//   Future<void> addPost(String title, String body, List<String> tags) async {
//     try {
//       loading = true;
//       notifyListeners();

//       final url = Uri.parse("https://dummyjson.com/posts/add");
//       final response = await http.post(
//         url,
//         headers: {"Content-Type": "application/json"},
//         body: jsonEncode({
//           "title": title,
//           "body": body,
//           "tags": tags,
//           "userId": 1,
//         }),
//       );

//       if (response.statusCode == 200) {
//         final data = jsonDecode(response.body);

//         // new post object create karo
//         final newPost = Post.fromJson(data);

//         // local list me add karo
//         posts.insert(0, newPost);

//         loading = false;
//         notifyListeners();
//       }
//     } catch (e) {
//       loading = false;
//       notifyListeners();
//     }
//   }