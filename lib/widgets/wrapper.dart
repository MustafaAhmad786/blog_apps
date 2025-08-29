import 'package:blog_app/providers/auth_provider.dart';
import 'package:blog_app/screen/home_screen.dart';
import 'package:blog_app/screen/login_screen.dart';
import 'package:blog_app/screen/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Wrapper extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);

    if (authProvider.isLoading) {
      return SplashScreen(); 
    } else if (authProvider.isLoggedIn) {
      return HomeScreen(); 
    } else {
      return LoginScreen(); 
    }
  }
}
