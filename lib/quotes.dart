import 'dart:convert';
import 'package:http/http.dart' as http;

import 'package:flutter/material.dart';

class Quotes extends StatefulWidget {
  const Quotes({super.key});

  @override
  State<StatefulWidget> createState() {
    return _QuotesState();
  }
}

class _QuotesState extends State<Quotes> {
  Future? _loadRandQuote;
  String _quote = '';
  String _authorName = '';

  Future<void> loadRandomQuote() async {
    final url = Uri.parse('https://zenquotes.io/api/random');
    final response = await http.post(url);
    if (response.statusCode >= 400) {
      print('---something went wrong');
    } else {
      final responseData = json.decode(response.body);
      _quote = responseData[0]['q'].toString();
      _authorName = responseData[0]['a'].toString();
    }
  }

  Future<void> loadKeywordQuote() async {
    final url = Uri.parse('https://zenquotes.io/api/quotes');
    final response = await http.post(url);
    if (response.statusCode >= 400) {
      print('---something went wrong');
    } else {
      final responseData = json.decode(response.body);
      _quote = responseData[0]['q'].toString();
      _authorName = responseData[0]['a'].toString();
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _loadRandQuote = loadRandomQuote();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/wooden_background.jpg'),
            fit: BoxFit.cover,
          ),
        ),
        child: Center(
          child: Column(
            children: [
              const Padding(
                padding: EdgeInsets.only(top: 48),
                child: Text(
                  'Quotes',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 32,
                  ),
                ),
              ),
              const SizedBox(
                height: 30,
              ),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      ElevatedButton(onPressed: () {}, child: const Text('Business')),
                      const SizedBox(
                        width: 10,
                      ),
                      ElevatedButton(onPressed: () {}, child: const Text('Amazing')),
                      const SizedBox(
                        width: 10,
                      ),
                      ElevatedButton(onPressed: () {}, child: const Text('Fitness')),
                      const SizedBox(
                        width: 10,
                      ),
                      ElevatedButton(
                        onPressed: () {},
                        child: const Text('Happiness'),
                      ),
                      const SizedBox(
                        width: 10,
                      ),
                      ElevatedButton(onPressed: () {}, child: const Text('Love')),
                    ],
                  ),
                ),
              ),
              const SizedBox(
                height: 30,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: Colors.black.withValues(alpha: 0.4),
                  ),
                  child: FutureBuilder(
                    future: _loadRandQuote,
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const Center(
                          child: CircularProgressIndicator(),
                        );
                      }
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            _quote,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 80,),
                          Text(
                            '- $_authorName',
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      backgroundColor: Colors.transparent,
    );
  }
}
