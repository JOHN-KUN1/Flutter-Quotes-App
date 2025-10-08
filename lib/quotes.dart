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
      setState(() {
        _quote = responseData[0]['q'].toString();
        _authorName = responseData[0]['a'].toString();
      });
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
            image: AssetImage('assets/background.jpg'),
            fit: BoxFit.cover,
          ),
        ),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.max,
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
              Expanded(
                child: Center(
                  child: Padding(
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
                          if (snapshot.connectionState ==
                              ConnectionState.waiting) {
                            return const Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Padding(
                                  padding: EdgeInsets.symmetric(vertical: 8.0),
                                  child: CircularProgressIndicator(),
                                ),
                              ],
                            );
                          }
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8.0,
                                ),
                                child: Text(
                                  _quote,
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              const SizedBox(
                                height: 80,
                              ),
                              Padding(
                                padding: const EdgeInsets.only(bottom: 8.0),
                                child: Text(
                                  '- $_authorName',
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 40.0),
                child: ElevatedButton.icon(
                  icon: const Icon(
                    Icons.forward,
                  ),
                  label: const Text('next'),
                  onPressed: () async {
                    await loadRandomQuote();
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
