import 'package:blog_app/models/posts.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/posts_provider.dart';

class PostTile extends StatelessWidget {
  final Post post;

  const PostTile({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<PostsProvider>(context, listen: false);

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.withOpacity(0.2), width: 1),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// TITLE + ACTION BUTTONS
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    post.title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                // update button
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () async {
                        await provider.deletePost(post.id);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text("Post deleted")),
                        );
                      },
                    ),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 6),

            /// BODY
            Text(
              post.body,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 12),
            ),

            const SizedBox(height: 8),

            /// TAGS
            Wrap(
              spacing: 6,
              children: post.tags.map((tag) {
                return Chip(
                  label: Text(tag, style: const TextStyle(fontSize: 10)),
                );
              }).toList(),
            ),

            const SizedBox(height: 8),

            /// STATS
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    const Icon(Icons.thumb_up, color: Colors.orange, size: 14),
                    const SizedBox(width: 4),
                    Text("${post.likes}"),
                  ],
                ),
                Row(
                  children: [
                    const Icon(
                      Icons.thumb_down,
                      color: Colors.orange,
                      size: 14,
                    ),
                    const SizedBox(width: 4),
                    Text("${post.dislikes}"),
                  ],
                ),
                Row(
                  children: [
                    const Icon(Icons.remove_red_eye_outlined, size: 14),
                    const SizedBox(width: 4),
                    Text("${post.views}"),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
