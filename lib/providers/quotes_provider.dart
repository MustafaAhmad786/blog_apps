import 'dart:convert';
import 'package:blog_app/models/quote.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class QuotesProvider with ChangeNotifier {
  bool loading = false;
  List<Quote> quotes = [];
  String? errorMessage;


  Future<void> getQuotes() async {
    try {
      loading = true;
      errorMessage = null;
      notifyListeners();

      final url = Uri.parse("https://dummyjson.com/quotes");
      final response = await http.get(url);

      if (response.statusCode == 200) {
        // print("response status: ${response.statusCode}");
        // print("Response: ${response.body}");
        final data = jsonDecode(response.body);
        final List quotesJson = data["quotes"];
        quotes = quotesJson.map((e) => Quote.fromJson(e)).toList();
        print("Successfully fetched ${quotes.length} quotes");
      } else {
        errorMessage = "Failed to load quotes: ${response.statusCode}";
        print("Failed: ${response.body}");
      }
    } catch (e) {
      errorMessage = "Error fetching quotes: $e";
      print("Error fetching quotes: $e");
    } finally {
      loading = false;
      notifyListeners();
    }
  }
}
