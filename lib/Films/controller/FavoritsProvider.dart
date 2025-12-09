import 'package:exercicio5/Films/model/model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


class FavoritsNotifier extends StateNotifier<List<Filme>> {
  FavoritsNotifier() : super([]);

  void toggleFavorite(Filme film) {
    if (state.contains(film)) {
      state = state.where((f) => f != film).toList();
    } else {
      state = [...state, film];
    }
  }
}
final favoritesProvider =
    StateNotifierProvider<FavoritsNotifier, List<Filme>>((ref) {
  return FavoritsNotifier();
});