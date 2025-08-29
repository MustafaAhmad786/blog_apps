import 'package:blog_app/providers/posts_provider.dart';
import 'package:blog_app/providers/auth_provider.dart';
import 'package:blog_app/providers/quotes_provider.dart';
import 'package:blog_app/screen/home_screen.dart';
import 'package:blog_app/screen/login_screen.dart';
import 'package:blog_app/screen/quotes_screen.dart';
import 'package:blog_app/widgets/wrapper.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => QuotesProvider()..getQuotes),
        ChangeNotifierProvider(create: (_) => PostsProvider()..fetchPosts()),
        ChangeNotifierProvider(
          create: (_) => AuthProvider()..checkLoginStatus(),
        ),
      ],
      child: const MyApp(),
    ),
  );
}

// class checkScreen extends StatelessWidget {
//   const checkScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(home: QuotesScreen());
//   }
// }

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, __) {
        return Consumer<AuthProvider>(
          builder: (context, auth, _) {
            return MaterialApp(
             
              themeMode: ThemeMode.dark,
              darkTheme: ThemeData(
                brightness: Brightness.dark,
                scaffoldBackgroundColor: Colors.black,
                inputDecorationTheme: InputDecorationTheme(
                  filled: true,
                  fillColor: Colors.grey[900],
                  // border: OutlineInputBorder(
                  //   borderRadius: BorderRadius.circular(10),
                  // ),
                ),
              ),
              debugShowCheckedModeBanner: false,
              title: "Blog App",
              home: Wrapper(),
            );
          },
        );
      },
    );
  }
}
