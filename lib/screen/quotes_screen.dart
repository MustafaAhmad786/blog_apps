import 'package:blog_app/widgets/qoute_card.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:blog_app/providers/quotes_provider.dart';

class QuotesScreen extends StatefulWidget {
  const QuotesScreen({super.key});

  @override
  State<QuotesScreen> createState() => _QuotesScreenState();
}

class _QuotesScreenState extends State<QuotesScreen> {
  @override
  void initState() {
    super.initState();
    // Screen load hote hi quotes fetch karein
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = Provider.of<QuotesProvider>(context, listen: false);
      if (provider.quotes.isEmpty) {
        provider.getQuotes();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final quotesProvider = Provider.of<QuotesProvider>(context);

    return Scaffold(
      appBar: AppBar(
        // backgroundColor: Colors.transparent,
        elevation: 0,
        title: Row(
          children: [
            Image.asset(
              "assets/icons/quote.png",
              height: 24,
              color: Colors.blue,
            ),
            SizedBox(width: 10.w),
            Text("Quotes", style: TextStyle(fontSize: 20, color: Colors.white)),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {
              print("Search pressed");
            },
            icon: Icon(Icons.search, color: Colors.white),
          ),
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.favorite, color: Colors.white),
          ),
        ],
      ),
      body: quotesProvider.loading
          ? const Center(child: CircularProgressIndicator())
          : quotesProvider.errorMessage != null
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "error message${quotesProvider.errorMessage!}",
                    style: TextStyle(color: Colors.red),
                  ),
                  SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () => quotesProvider.getQuotes(),
                    child: Text("Retry"),
                  ),
                ],
              ),
            )
          : quotesProvider.quotes.isEmpty
          ? Center(
              child: Text(
                "No quotes available",
                style: TextStyle(color: Colors.red),
              ),
            )
          : Padding(
              padding: EdgeInsets.all(12.w),
              child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: MediaQuery.of(context).size.width < 600
                      ? 1
                      : MediaQuery.of(context).size.width < 900
                      ? 2
                      : 3,
                  crossAxisSpacing: 12.w,
                  mainAxisSpacing: 12.h,
                  childAspectRatio: 1.6,
                ),
                itemCount: quotesProvider.quotes.length,
                itemBuilder: (context, index) {
                  final quote = quotesProvider.quotes[index];
                  return QuoteCard(quote: quote);
                },
              ),
            ),
    );
  }
}
