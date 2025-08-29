import 'package:blog_app/providers/posts_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AddPostScreen extends StatefulWidget {
  const AddPostScreen({super.key});

  @override
  State<AddPostScreen> createState() => _AddPostScreenState();
}

class _AddPostScreenState extends State<AddPostScreen> {
  final _titleController = TextEditingController();
  final _bodyController = TextEditingController();
  final _tagController = TextEditingController();

  final List<String> _tags = []; // ✅ multiple tags store karne ke liye

  @override
  Widget build(BuildContext context) {
    final postProvider = Provider.of<PostsProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Add Post")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Title"),
              const SizedBox(height: 5),
              TextField(
                controller: _titleController,
                decoration: const InputDecoration(
                  hintText: "Enter post title...",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 12),
              const Text("Body"),
              const SizedBox(height: 5),
              TextField(
                controller: _bodyController,
                decoration: const InputDecoration(
                  hintText: "Write your post content...",
                  border: OutlineInputBorder(),
                ),
                maxLines: 6,
              ),

              const SizedBox(height: 12),
              const Text("Tags"),
              const SizedBox(height: 5),

              Wrap(
                spacing: 8,
                children:
                    _tags
                        .map(
                          (tag) => Chip(
                            label: Text(tag),
                            deleteIcon: const Icon(Icons.close, size: 16),
                            onDeleted: () {
                              setState(() {
                                _tags.remove(tag);
                              });
                            },
                          ),
                        )
                        .toList(),
              ),

              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _tagController,
                      decoration: const InputDecoration(
                        hintText: "Add a tag...",
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  ElevatedButton(
                    onPressed: () {
                      if (_tagController.text.trim().isNotEmpty) {
                        setState(() {
                          _tags.add(_tagController.text.trim());
                          _tagController.clear();
                        });
                      }
                    },
                    child: const Text("Add"),
                  ),
                ],
              ),

              const SizedBox(height: 20),
              Center(
                child: ElevatedButton(
                  onPressed:
                      postProvider.loading
                          ? null // ✅ disable button while loading
                          : () async {
                            final title = _titleController.text.trim();
                            final body = _bodyController.text.trim();

                            if (title.isNotEmpty && body.isNotEmpty) {
                              await postProvider.addPost(
                                title,
                                body,
                                _tags 
                              );

                              if (!mounted) return;
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text("Post Added!")),
                              );

                              Navigator.pop(context); // ✅ back to posts list
                            }
                          },
                  child:
                      postProvider.loading
                          ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                          : const Text("Add Post"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
