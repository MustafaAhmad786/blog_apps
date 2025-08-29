import 'package:blog_app/screen/edit_profile_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:blog_app/providers/auth_provider.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);
    // Dummy data - aap ise apne actual user data se replace kar sakte hain
    final String userName = "John Doe";
    final String userEmail = "johndoe@example.com";
    final String joinDate = "Member since Jan 2023";
    final int postsCount = 24;
    final int followersCount = 145;
    final int followingCount = 89;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 200.0,
            floating: false,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                "Profile",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20.0,
                  fontWeight: FontWeight.bold,
                ),
              ),
              background: ShaderMask(
                shaderCallback: (rect) {
                  return LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Colors.black54, Colors.transparent],
                  ).createShader(
                    Rect.fromLTRB(10, 10, rect.width, rect.height),
                  );
                },
                blendMode: BlendMode.darken,
                child: Image.network(
                  "https://images.unsplash.com/photo-1517841905240-472988babdf9?ixlib=rb-4.0.3&ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&auto=format&fit=crop&w=774&q=80",
                  fit: BoxFit.cover,
                ),
              ),
            ),
            actions: [
              IconButton(
                icon: Icon(Icons.edit),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => EditProfileScreen(),
                    ),
                  );
                },
              ),
            ],
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  // Profile Picture and Basic Info
                  Stack(
                    alignment: Alignment.bottomRight,
                    children: [
                      CircleAvatar(
                        radius: 50,
                        backgroundImage: NetworkImage(
                          "https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?ixlib=rb-4.0.3&ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&auto=format&fit=crop&w=880&q=80",
                        ),
                      ),
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.blue,
                          shape: BoxShape.circle,
                        ),
                        child: IconButton(
                          icon: Icon(
                            Icons.camera_alt,
                            size: 20,
                            color: Colors.white,
                          ),
                          onPressed: () {
                            // Change profile picture
                          },
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 16),
                  Text(
                    userName,
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 4),
                  Text(
                    userEmail,
                    style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                  ),
                  SizedBox(height: 4),
                  Text(
                    joinDate,
                    style: TextStyle(fontSize: 14, color: Colors.grey[500]),
                  ),
                  SizedBox(height: 24),

                  // Stats Row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildStatColumn(postsCount, "Posts"),
                      _buildStatColumn(followersCount, "Followers"),
                      _buildStatColumn(followingCount, "Following"),
                    ],
                  ),
                  SizedBox(height: 24),

                  // Profile Actions
                  _buildProfileActionButton(
                    icon: Icons.person,
                    title: "Edit Profile",
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => EditProfileScreen(),
                        ),
                      );
                    },
                  ),
                  _buildProfileActionButton(
                    icon: Icons.settings,
                    title: "Settings",
                    onTap: () {
                      // Navigate to settings
                    },
                  ),
                  _buildProfileActionButton(
                    icon: Icons.notifications,
                    title: "Notifications",
                    onTap: () {
                      // Navigate to notifications
                    },
                  ),
                  _buildProfileActionButton(
                    icon: Icons.help,
                    title: "Help & Support",
                    onTap: () {
                      // Navigate to help
                    },
                  ),
                  SizedBox(height: 16),

                  // Logout Button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red[50],
                        foregroundColor: Colors.red,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () {
                        _showLogoutDialog(context);
                      },
                      child: Text("Log Out"),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatColumn(int count, String label) {
    return Column(
      children: [
        Text(
          count.toString(),
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.blue[700],
          ),
        ),
        SizedBox(height: 4),
        Text(label, style: TextStyle(fontSize: 14, color: Colors.grey[600])),
      ],
    );
  }

  Widget _buildProfileActionButton({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return Card(
      margin: EdgeInsets.symmetric(vertical: 6),
      child: ListTile(
        leading: Icon(icon, color: Colors.blue),
        title: Text(title),
        trailing: Icon(Icons.arrow_forward_ios, size: 16),
        onTap: onTap,
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text("Log Out"),
          content: Text("Are you sure you want to log out?"),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text("Cancel"),
            ),
            TextButton(
              onPressed: () async {
                Navigator.of(context).pop();
                await Provider.of<AuthProvider>(
                  context,
                  listen: false,
                ).logout();
                // Navigate to login screen or home
              },
              child: Text("Log Out", style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );
  }
}

////////////////////////////////////////////////////////////////////////////////////////////////////////

// class MyProfile extends StatelessWidget {
//   const MyProfile({super.key});



//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Profile")),
//       body: Consumer<AuthProvider>(
//         builder: (context, userProvider, child) {
//           if (userProvider.isLoading) {
//             return const Center(child: CircularProgressIndicator());
//           } else if (userProvider.user == null) {
//             return const Center(child: Text("No user data found"));
//           } else {
//             final user = userProvider.user!;
//             return Center(
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Text("Name: ${user.firstName} ${user.lastName}"),
//                   Text("Email: ${user.email}"),
//                 ],
//               ),
//             );
//           }
//         },
//       ),
//     );
//   }
// }


// Consumer<AuthProvider>(
//         builder: (context, userProvider, child) {
//           if (userProvider.isLoading) {
//             return const Center(child: CircularProgressIndicator());
//           } else if (userProvider.user == null) {
//             return const Center(child: Text("No user data found"));
//           } else {
//             final user = userProvider.user!;
//             return Center(
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Text("Name: ${user.firstName} ${user.lastName}"),
//                   Text("Email: ${user.email}"),
//                 ],
//               ),
//             );
//           }
//         },
//       ),
