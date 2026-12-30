import 'package:flutter/material.dart';
import 'package:mobile/api/api.dart';
import 'package:mobile/movie.dart';
import 'package:mobile/screens/add_movie_screen.dart';
import 'package:mobile/screens/movie_details_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final Api api = Api();

  late Future<List<Movie>> moviesFuture;

  @override
  void initState() {
    super.initState();
    moviesFuture = api.getMovies();
  }

  void loadMovies() {
    setState(() {
      moviesFuture = api.getMovies();
    });
  }

  Future<bool> deleteMovie(int movieId) async {
    try {
      await api.deleteMovie(movieId);

      if (!mounted) return false;

      loadMovies();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Movie deleted successfully')),
      );

      return true;
    } catch (e) {
      if (!mounted) return false;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Delete failed: $e')));

      return false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddMovieScreen()),
          );

          if (result == true) {
            loadMovies();
          }
        },
        child: const Icon(Icons.add),
      ),
      appBar: AppBar(
        title: const Text('My Movies and Series'),
        actions: [
          IconButton(onPressed: loadMovies, icon: const Icon(Icons.refresh)),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(12),

        child: FutureBuilder<List<Movie>>(
          future: moviesFuture,

          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }

            if (snapshot.hasError) {
              return Center(child: Text('ERROR: ${snapshot.error}'));
            }

            final movies = snapshot.data ?? [];

            if (movies.isEmpty) {
              return const Center(child: Text('No movies found'));
            }

            return ListView.builder(
              itemCount: movies.length,

              itemBuilder: (context, index) {
                final movie = movies[index];

                return Dismissible(
                  key: ValueKey(movie.id),

                  direction: DismissDirection.endToStart,

                  confirmDismiss: (direction) {
                    return deleteMovie(movie.id);
                  },

                  background: Container(
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 20),

                    child: const Icon(
                      Icons.delete,
                      color: Colors.white,
                      size: 30,
                    ),
                  ),

                  child: Card(
                    child: ListTile(
                      title: Text(
                        movie.name,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),

                      subtitle: Text(
                        '${movie.year} - ${movie.contentType}',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),

                      leading: Image.network(
                        movie.imageUrl,
                        width: 55,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return const Icon(Icons.movie);
                        },
                      ),

                      trailing: IconButton(
                        onPressed: () async {
                          try {
                            await api.updateWatched(movie.id, !movie.watched);

                            if (!mounted) return;

                            loadMovies();
                          } catch (e) {
                            if (!mounted) return;

                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('Update failed: $e')),
                            );
                          }
                        },

                        icon: Icon(
                          movie.watched
                              ? Icons.check_box_outlined
                              : Icons.cancel_outlined,
                        ),
                      ),

                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                MovieDetailsScreen(movie: movie),
                          ),
                        );
                      },
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
