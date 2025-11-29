import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/aula.dart';

// Provider para cargar las aulas desde el archivo JSON
final aulasProvider = FutureProvider<List<Aula>>((ref) async {
  final String response = await rootBundle.loadString('assets/data/aulas.json');
  final data = json.decode(response);
  final List<dynamic> aulasJson = data['aulas'];
  return aulasJson.map((json) => Aula.fromJson(json)).toList();
});

// Provider para el término de búsqueda
final searchQueryProvider = StateProvider<String>((ref) => '');

// Provider para las aulas filtradas según la búsqueda
final filteredAulasProvider = Provider<AsyncValue<List<Aula>>>((ref) {
  final aulasAsync = ref.watch(aulasProvider);
  final searchQuery = ref.watch(searchQueryProvider);

  return aulasAsync.when(
    data: (aulas) {
      if (searchQuery.isEmpty) {
        return AsyncValue.data(aulas);
      }
      final filtered = aulas.where((aula) => aula.matchesSearch(searchQuery)).toList();
      return AsyncValue.data(filtered);
    },
    loading: () => const AsyncValue.loading(),
    error: (error, stack) => AsyncValue.error(error, stack),
  );
});

