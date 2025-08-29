import 'package:blog_app/providers/posts_provider.dart';
import 'package:blog_app/screen/add_post_screen.dart';
import 'package:blog_app/screen/post_edit_screen.dart';
import 'package:blog_app/screen/profile_screen.dart';
import 'package:blog_app/screen/quotes_screen.dart';

import 'package:blog_app/screen/search_screen_filter.dart';
import 'package:blog_app/widgets/post_tile.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  final int? postId;
  const HomeScreen({super.key, this.postId});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    const PostsListPage(),
    QuotesScreen(),
    ProfileScreen(),
  ];
  void initState() {
    super.initState();
    Future.microtask(() {
      Provider.of<PostsProvider>(context, listen: false).fetchPosts();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _selectedIndex == 1
          ? null
          : _selectedIndex == 2
          ? null
          : AppBar(
              title: const Text("Daily Stories"),
              actions: [
                IconButton(
                  icon: const Icon(Icons.search),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => SearchScreen()),
                    );
                  },
                ),
                Container(
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 77, 60, 60),
                    shape: BoxShape.circle,
                  ),
                  child: IconButton(
                    icon: const Icon(Icons.add),

                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => AddPostScreen(),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
      body: _pages[_selectedIndex],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
            icon: Icon(Icons.transfer_within_a_station_outlined),
            label: "Qoutres",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}

class PostsListPage extends StatelessWidget {
  const PostsListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<PostsProvider>(
      builder: (context, provider, child) {
        if (provider.loading && provider.posts.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }

        if (provider.posts.isEmpty) {
          return RefreshIndicator(
            onRefresh: () async {
              await Provider.of<PostsProvider>(
                context,
                listen: false,
              ).fetchPosts();
            },
            child: ListView(
              children: const [
                Center(
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 300),
                    child: Text("No posts found"),
                  ),
                ),
              ],
            ),
          );
        }

        return RefreshIndicator(
          onRefresh: () async {
            await Provider.of<PostsProvider>(
              context,
              listen: false,
            ).fetchPosts();
          },
          child: ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: provider.posts.length,
            itemBuilder: (context, index) {
              final post = provider.posts[index];

              return GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => PostEditScreen(post: post),
                    ),
                  );
                },
                child: PostTile(post: post),
              );
            },
          ),
        );
      },
    );
  }
}
