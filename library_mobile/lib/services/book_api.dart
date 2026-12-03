import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/book.dart';

class BookApi {
  BookApi({
    http.Client? client,
    String? baseUrl,
  })  : _client = client ?? http.Client(),
        _baseUrl = baseUrl ??
            const String.fromEnvironment(
              'API_BASE_URL',
              defaultValue: 'http://10.0.2.2:8080/api',
            );

  final http.Client _client;
  final String _baseUrl;

  Future<List<Book>> getBooks() async {
    final response = await _client.get(Uri.parse('$_baseUrl/books'));
    _checkResponse(response);
    final json = jsonDecode(response.body) as List<dynamic>;
    return json
        .map((item) => Book.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<Book> createBook(BookDraft draft) async {
    final response = await _client.post(
      Uri.parse('$_baseUrl/books'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(draft.toJson()),
    );
    _checkResponse(response);
    return Book.fromJson(jsonDecode(response.body) as Map<String, dynamic>);
  }

  Future<Book> updateBook(int id, BookDraft draft) async {
    final response = await _client.put(
      Uri.parse('$_baseUrl/books/$id'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(draft.toJson()),
    );
    _checkResponse(response);
    return Book.fromJson(jsonDecode(response.body) as Map<String, dynamic>);
  }

  Future<void> deleteBook(int id) async {
    final response = await _client.delete(Uri.parse('$_baseUrl/books/$id'));
    _checkResponse(response);
  }

  void _checkResponse(http.Response response) {
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw Exception(
        'Request failed (${response.statusCode})'
        '${response.body.isEmpty ? '' : ': ${response.body}'}',
      );
    }
  }
}
