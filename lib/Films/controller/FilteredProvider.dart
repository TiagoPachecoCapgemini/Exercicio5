import 'package:exercicio5/Films/controller/FilmProvider.dart';
import 'package:exercicio5/Films/controller/SearchProvider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../model/model.dart';

final filteredFilmesProvider = Provider<List<Filme>>((ref) {
  final query = ref.watch(searchQueryProvider);
  final filmesAsync = ref.watch(filmsProvider);

  return filmesAsync.when(
    data: (filmes) {
      if (query.isEmpty) {
        return filmes;
      } else {
        return filmes
            .where((f) => f.title.contains(query))
            .toList();
      }
    },
    loading: () => [], 
    error: (err, stack) => [], 
  );
}); 