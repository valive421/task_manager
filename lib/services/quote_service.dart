import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:task_manager_app/models/quote.dart';

class QuoteService {
  static const String _baseUrl = 'https://dummyjson.com';

  Future<Quote> _fetchRandomQuote() async {
    final response = await http
        .get(Uri.parse('$_baseUrl/quotes/random'))
        .timeout(const Duration(seconds: 10));

    if (response.statusCode != 200) {
      throw 'Failed to load quote. Status code: ${response.statusCode}';
    }

    final decoded = jsonDecode(response.body);
    if (decoded is Map<String, dynamic>) {
      return Quote.fromJson(decoded);
    }

    throw 'Unexpected quote response format.';
  }

  /// Fetch one or more random quotes.
  ///
  /// DummyJSON does not support the same filter surface as Quotable, so the
  /// optional filters are applied client-side after fetching random quotes.
  Future<List<Quote>> getRandomQuotes({
    int limit = 1,
    int? maxLength,
    int? minLength,
    String? tags,
    String? author,
  }) async {
    try {
      final effectiveLimit = limit.clamp(1, 20);
      final requestedAuthor = author?.trim().toLowerCase();
      final requestedTags = tags?.trim().toLowerCase();
      final results = <Quote>[];
      final seen = <String>{};
      var attempts = 0;
      final maxAttempts = effectiveLimit * 5;

      while (results.length < effectiveLimit && attempts < maxAttempts) {
        attempts++;
        final quote = await _fetchRandomQuote();

        if (maxLength != null && quote.content.length > maxLength) {
          continue;
        }

        if (minLength != null && quote.content.length < minLength) {
          continue;
        }

        if (requestedAuthor != null && requestedAuthor.isNotEmpty) {
          final normalizedAuthor = quote.author.toLowerCase();
          if (!normalizedAuthor.contains(requestedAuthor)) {
            continue;
          }
        }

        if (requestedTags != null && requestedTags.isNotEmpty) {
          final normalizedContent = quote.content.toLowerCase();
          final normalizedAuthor = quote.author.toLowerCase();
          final tagMatches = requestedTags
              .split(',')
              .map((tag) => tag.trim())
              .where((tag) => tag.isNotEmpty)
              .any((tag) =>
                  normalizedContent.contains(tag) ||
                  normalizedAuthor.contains(tag));
          if (!tagMatches) {
            continue;
          }
        }

        final key = '${quote.content}|${quote.author}';
        if (seen.add(key)) {
          results.add(quote);
        }
      }

      if (results.isEmpty) {
        throw 'No quotes matched the requested filters.';
      }

      return results;
    } on http.ClientException catch (e) {
      throw 'Network error: $e';
    } catch (e) {
      throw 'Error fetching quotes: $e';
    }
  }

  /// Fetch a single random quote for the home dashboard.
  Future<Quote> getRandomQuote() async {
    final quotes = await getRandomQuotes(limit: 1);
    if (quotes.isEmpty) {
      throw 'No quotes returned from the API.';
    }
    return quotes.first;
  }

  /// Fetch random quotes with specific parameters.
  Future<Quote> getRandomQuoteByTag(String tag) async {
    final quotes = await getRandomQuotes(limit: 1, tags: tag);
    if (quotes.isEmpty) {
      throw 'No quotes returned for the requested tag.';
    }
    return quotes.first;
  }
}
