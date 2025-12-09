import 'package:exercicio5/Films/controller/FavoritsProvider.dart';
import 'package:exercicio5/Films/controller/FilmProvider.dart';
import 'package:exercicio5/Films/controller/FilteredProvider.dart';
import 'package:exercicio5/Films/controller/SearchProvider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Filmes - Studio Ghibli"),
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(60),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Consumer(
              builder: (context, ref, _) {
                return TextField(
                  decoration: InputDecoration(
                    hintText: "Pesquisar por Filme...",
                    prefixIcon: Icon(Icons.search),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    filled: true,
                    fillColor: Colors.white,
                  ),
                  onChanged: (value) {
                    ref.read(searchQueryProvider.notifier).state = value;
                  },
                );
              },
            ),
          ),
        ),
      ),
      body: Consumer(
        builder: (context, ref, _) {
          final films = ref.watch(filmsProvider);
          final filtratedFilms = ref.watch(filteredFilmesProvider);

          return films.when(
            data: (_) => Padding(
              padding: const EdgeInsets.all(8.0),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AlignedGridView.count(
                      crossAxisCount: 2,
                      mainAxisSpacing: 8,
                      crossAxisSpacing: 8,
                      itemCount: filtratedFilms.length,
                      shrinkWrap: true,

                      itemBuilder: (context, index) {
                        final filme = filtratedFilms[index];
                        return Card(
                          elevation: 3,
                          child: Column(
                            children: [
                              CachedNetworkImage(
                                imageUrl: filme.image,
                                fit: BoxFit.cover,
                                placeholder: (context, url) =>
                                    Center(child: CircularProgressIndicator()),
                                errorWidget: (context, url, error) =>
                                    Icon(Icons.error),
                              ),
                              ListTile(
                                title: Text(
                                  filme.title,
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                trailing: Consumer(
                                  builder: (context, ref, _) {
                                    final favorites = ref.watch(
                                      favoritesProvider,
                                    );
                                    final isFavorite = favorites.contains(
                                      filme,
                                    );

                                    return IconButton(
                                      icon: Icon(
                                        isFavorite
                                            ? Icons.favorite
                                            : Icons.favorite_border,
                                        color: isFavorite ? Colors.red : null,
                                      ),
                                      onPressed: () {
                                        ref
                                            .read(favoritesProvider.notifier)
                                            .toggleFavorite(filme);
                                      },
                                    );
                                  },
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),

                    SizedBox(height: 20),

                    Consumer(
                      builder: (context, ref, _) {
                        final favorites = ref.watch(favoritesProvider);

                        if (favorites.isEmpty) {
                          return Text("Nenhum favorito ainda.");
                        }

                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                vertical: 8.0,
                              ),
                              child: Text(
                                "Favoritos:",
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.deepPurple,
                                ),
                              ),
                            ),
                            ListView.builder(
                              itemCount: favorites.length,
                              shrinkWrap: true,
                              physics: NeverScrollableScrollPhysics(),
                              itemBuilder: (context, index) {
                                final fav = favorites[index];
                                return Card(
                                  margin: const EdgeInsets.symmetric(
                                    vertical: 6,
                                    horizontal: 4,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  elevation: 3,
                                  child: ListTile(
                                    leading: ClipRRect(
                                      borderRadius: BorderRadius.circular(8),
                                      child: CachedNetworkImage(
                                        imageUrl: fav.image,
                                        width: 60,
                                        height: 60,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                    title: Text(
                                      fav.title,
                                      style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 16,
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ],
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
            loading: () => Center(child: CircularProgressIndicator()),
            error: (err, stack) => Center(child: Text("Erro: $err")),
          );
        },
      ),
    );
  }
}
