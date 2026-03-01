import 'package:flutter/material.dart';

import '../models/pokemon.dart';
import '../models/pokemon_detail.dart';
import '../services/pokemon_api.dart';

class PokemonDetailScreen extends StatefulWidget {
  final Pokemon pokemon;

  const PokemonDetailScreen({super.key, required this.pokemon});

  @override
  State<PokemonDetailScreen> createState() => _PokemonDetailScreenState();
}

class _PokemonDetailScreenState extends State<PokemonDetailScreen> {
  final PokemonApi _api = PokemonApi();

  PokemonDetail? _detail;
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadDetail();
  }

  Future<void> _loadDetail() async {
    try {
      setState(() {
        _loading = true;
        _error = null;
      });

      final d = await _api.fetchPokemonDetail(widget.pokemon.id);

      setState(() {
        _detail = d;
        _loading = false;
      });
    } catch (e) {
      setState(() {
        _error = e.toString();
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.pokemon;

    return Scaffold(
      appBar: AppBar(title: Text(p.name)),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _error != null
              ? Center(child: Text(_error!))
              : _buildBody(),
    );
  }

  Widget _buildBody() {
    final d = _detail!;
    final p = widget.pokemon;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Center(child: Image.network(p.imageUrl, height: 180)),
        const SizedBox(height: 16),
        Text('Name: ${d.name}', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 8),
        Text('Types: ${d.typeNames.join(", ")}'),
        const SizedBox(height: 8),
        Text('Height: ${d.heightInMeters} m'),
        Text('Weight: ${d.weightInKg} kg'),
        const SizedBox(height: 16),
        const Text('Sprites:', style: TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            if (d.sprites.frontDefault != null)
              Image.network(d.sprites.frontDefault!, width: 96, height: 96),
            if (d.sprites.frontShiny != null)
              Image.network(d.sprites.frontShiny!, width: 96, height: 96),
          ],
        ),
      ],
    );
  }
}