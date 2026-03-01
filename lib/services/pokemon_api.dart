import 'dart:convert';
import 'package:http/http.dart' as http;

import '../models/pokemon.dart';
import '../models/pokemon_detail.dart';

class PokemonApi {
  static const String _baseUrl = 'https://pokeapi.co/api/v2';

  Future<List<Pokemon>> fetchPokemonList({int limit = 50, int offset = 0}) async {
    final uri = Uri.parse('$_baseUrl/pokemon?limit=$limit&offset=$offset');
    final response = await http.get(uri);

    if (response.statusCode != 200) {
      throw Exception('Failed to load list: ${response.statusCode}');
    }

    final Map<String, dynamic> data = jsonDecode(response.body);
    final List<dynamic> results = data['results'] as List<dynamic>;

    return results
        .map((e) => Pokemon.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }

  Future<PokemonDetail> fetchPokemonDetail(int id) async {
    final uri = Uri.parse('$_baseUrl/pokemon/$id');
    final response = await http.get(uri);

    if (response.statusCode != 200) {
      throw Exception('Failed to load detail: ${response.statusCode}');
    }

    final Map<String, dynamic> data = jsonDecode(response.body);
    return PokemonDetail.fromJson(data);
  }
}