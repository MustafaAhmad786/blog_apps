import 'package:blog_app/models/posts.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PostDetailScreen extends StatelessWidget {
  final Post post;
  const PostDetailScreen({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text("Post Details")),
      body: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
         
          children: [
            Row(
              children: [
                Row(
                  children: [
                    Icon(Icons.thumb_up, color: Colors.orange, size: 18.sp),
                    SizedBox(width: 4.w),
                    Text("${post.likes}"),
                    SizedBox(width: 12.w),
                    Icon(Icons.thumb_down, color: Colors.orange, size: 18.sp),
                    SizedBox(width: 4.w),
                    Text("${post.dislikes}"),
                    SizedBox(width: 12.w),
                    Icon(Icons.comment, size: 18.sp),
                    SizedBox(width: 4.w),

                    SizedBox(width: 12.w),
                    Icon(Icons.visibility, size: 18.sp),
                    SizedBox(width: 4.w),
                    Text("${post.views}"),
                  ],
                ),
              ],
            ),
            SizedBox(height: 16.h),
            Text(
              post.title,
              style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 12.h),
            Expanded(
              child: SingleChildScrollView(
                child: Text(post.body, style: TextStyle(fontSize: 14.sp)),
              ),
            ),
            SizedBox(height: 20.h),
            ElevatedButton.icon(
              onPressed: () {},
              icon: Icon(Icons.delete, size: 16.sp),
              label: Text("Delete Post"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                minimumSize: Size(double.infinity, 48.h),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
