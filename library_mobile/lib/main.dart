import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

void main() {
  runApp(const LibraryApp());
}

class LibraryApp extends StatelessWidget {
  const LibraryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Library Management',
      theme: ThemeData(
        colorSchemeSeed: Colors.green,
        useMaterial3: true,
      ),
      home: const BackendTestPage(),
    );
  }
}

class BackendTestPage extends StatefulWidget {
  const BackendTestPage({super.key});

  @override
  State<BackendTestPage> createState() => _BackendTestPageState();
}

class _BackendTestPageState extends State<BackendTestPage> {
  String result = 'ចុចប៊ូតុងខាងក្រោមដើម្បីភ្ជាប់ Backend';
  bool loading = false;

  Future<void> checkBackend() async {
    setState(() {
      loading = true;
      result = 'កំពុងភ្ជាប់... / Connecting...';
    });

    try {
      final response = await http
          .get(Uri.parse('http://10.0.2.2:8080/api/health'))
          .timeout(const Duration(seconds: 10));

      final data = jsonDecode(response.body);

      setState(() {
        result = 'HTTP Status: ${response.statusCode}\n'
            '${const JsonEncoder.withIndent('  ').convert(data)}';
      });
    } catch (e) {
      setState(() {
        result = 'Connection failed!\n$e';
      });
    } finally {
      setState(() {
        loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Library Management'),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.local_library,
                size: 80,
                color: Colors.green,
              ),
              const SizedBox(height: 16),
              const Text(
                'Library Management System',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              const Text('ប្រព័ន្ធគ្រប់គ្រងបណ្ណាល័យ'),
              const SizedBox(height: 24),
              FilledButton.icon(
                onPressed: loading ? null : checkBackend,
                icon: const Icon(Icons.cloud_sync),
                label: const Text('Test Backend Connection'),
              ),
              const SizedBox(height: 24),
              SelectableText(
                result,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
