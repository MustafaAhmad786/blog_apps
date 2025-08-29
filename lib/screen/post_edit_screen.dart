import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:blog_app/providers/posts_provider.dart';
import 'package:blog_app/models/posts.dart';

class PostEditScreen extends StatefulWidget {
  final Post post;
  const PostEditScreen({super.key, required this.post});

  @override
  State<PostEditScreen> createState() => _PostEditScreenState();
}

class _PostEditScreenState extends State<PostEditScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titleController;
  late TextEditingController _bodyController;
  late TextEditingController _tagsController;
  final List<String> _tags = [];

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.post.title);
    _bodyController = TextEditingController(text: widget.post.body);
    _tagsController = TextEditingController();
    _tags.addAll(widget.post.tags);
  }

  @override
  Widget build(BuildContext context) {
    final postsProvider = Provider.of<PostsProvider>(context);
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Edit Post"),
        actions: [
          IconButton(
            icon: const Icon(Icons.save),
            onPressed: () => _savePost(postsProvider),
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(16.w),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title Field
                Text(
                  "Title",
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.bold,
                    color: isDarkMode ? Colors.white70 : Colors.black87,
                  ),
                ),
                SizedBox(height: 8.h),
                TextFormField(
                  controller: _titleController,
                  style: TextStyle(
                    color: isDarkMode ? Colors.white : Colors.black,
                  ),
                  decoration: InputDecoration(
                    hintText: "Enter post title...",
                    border: UnderlineInputBorder(
                      borderRadius: BorderRadius.circular(12.r),
                      borderSide: BorderSide(
                        width: 3.0, // yaha width set karo (kam ya zyada)
                        color: Colors.red,
                      ),
                    ),
                    filled: true,
                    fillColor: Color(0xFF1E1E1E),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter a title';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20.h),

                // Body Field
                Text(
                  "Body",
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.bold,
                    color: Colors.white70,
                  ),
                ),
                SizedBox(height: 8.h),
                TextFormField(
                  controller: _bodyController,
                  maxLines: 8,
                  style: TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    hintText: "Write your post content...",
                    border: OutlineInputBorder(
                      borderSide: BorderSide(
                        width: 1.5,
                        color: Colors.red,
                        style: BorderStyle.solid,
                      ),
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    filled: true,

                    fillColor: Color(0xFF1E1E1E),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter post content';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20.h),

                // Tags Section
                Text(
                  "Tags",
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.bold,
                    color: isDarkMode ? Colors.white70 : Colors.black87,
                  ),
                ),
                SizedBox(height: 8.h),

                // Display current tags
                if (_tags.isNotEmpty) ...[
                  Wrap(
                    spacing: 8.w,
                    children: _tags
                        .map(
                          (tag) => Chip(
                            label: Text(
                              tag,
                              style: TextStyle(
                                color: isDarkMode ? Colors.white : Colors.black,
                              ),
                            ),
                            backgroundColor: isDarkMode
                                ? Colors.purple[800]
                                : Colors.purple[100],
                            deleteIcon: Icon(
                              Icons.close,
                              size: 16,
                              color: isDarkMode ? Colors.white : Colors.black,
                            ),
                            onDeleted: () {
                              setState(() {
                                _tags.remove(tag);
                              });
                            },
                          ),
                        )
                        .toList(),
                  ),
                  SizedBox(height: 12.h),
                ],

                // Add new tag
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: _tagsController,
                        style: TextStyle(
                          color: isDarkMode ? Colors.white : Colors.black,
                        ),
                        decoration: InputDecoration(
                          hintText: "Add a new tag...",
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                          filled: true,
                          fillColor: isDarkMode
                              ? Colors.grey[800]
                              : Colors.grey[100],
                        ),
                        onFieldSubmitted: (value) {
                          if (value.trim().isNotEmpty) {
                            setState(() {
                              _tags.add(value.trim());
                              _tagsController.clear();
                            });
                          }
                        },
                      ),
                    ),
                    SizedBox(width: 8.w),
                    ElevatedButton(
                      onPressed: () {
                        if (_tagsController.text.trim().isNotEmpty) {
                          setState(() {
                            _tags.add(_tagsController.text.trim());
                            _tagsController.clear();
                          });
                        }
                      },
                      child: const Text("Add"),
                    ),
                  ],
                ),
                SizedBox(height: 30.h),

                // Stats Info
                Card(
                  color: isDarkMode ? Colors.grey[800] : Colors.grey[100],
                  child: Padding(
                    padding: EdgeInsets.all(12.w),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildStatItem(
                          Icons.thumb_up,
                          widget.post.likes.toString(),
                          isDarkMode,
                        ),
                        _buildStatItem(
                          Icons.thumb_down,
                          widget.post.dislikes.toString(),
                          isDarkMode,
                        ),
                        _buildStatItem(
                          Icons.remove_red_eye,
                          widget.post.views.toString(),
                          isDarkMode,
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 20.h),

                // Save Button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: postsProvider.loading
                        ? null
                        : () => _savePost(postsProvider),
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.symmetric(vertical: 16.h),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                    ),
                    child: postsProvider.loading
                        ? SizedBox(
                            width: 20.w,
                            height: 20.h,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : Text(
                            "Update Post",
                            style: TextStyle(fontSize: 16.sp),
                          ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStatItem(IconData icon, String value, bool isDarkMode) {
    return Column(
      children: [
        Icon(icon, color: isDarkMode ? Colors.white70 : Colors.grey[700]),
        SizedBox(height: 4.h),
        Text(
          value,
          style: TextStyle(
            color: isDarkMode ? Colors.white70 : Colors.grey[700],
          ),
        ),
      ],
    );
  }

  Future<void> _savePost(PostsProvider postsProvider) async {
    if (_formKey.currentState!.validate()) {
      final title = _titleController.text.trim();
      final body = _bodyController.text.trim();

      if (title.isNotEmpty && body.isNotEmpty) {
        try {
          // Create updated post object
          final updatedPost = Post(
            id: widget.post.id,
            title: title,
            body: body,
            tags: _tags,
            likes: widget.post.likes,
            dislikes: widget.post.dislikes,
            views: widget.post.views,
            // userId: widget.post.userId,
          );

          // Call update method in provider
          await postsProvider.updatePost(updatedPost);

          if (!mounted) return;

          // Show success message
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text("Post updated successfully!"),
              backgroundColor: Colors.green,
            ),
          );

          // Navigate back
          Navigator.pop(context);
        } catch (e) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text("Failed to update post: $e"),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _bodyController.dispose();
    _tagsController.dispose();
    super.dispose();
  }
}
