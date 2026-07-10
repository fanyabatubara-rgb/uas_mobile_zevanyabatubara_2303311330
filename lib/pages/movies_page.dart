import 'package:flutter/material.dart';
import '../services/api_service.dart';

class MoviesPage extends StatefulWidget {
  final Function(Map<String, dynamic>) onMovieTap;

  const MoviesPage({
    super.key,
    required this.onMovieTap,
  });

  @override
  State<MoviesPage> createState() => _MoviesPageState();
}

class _MoviesPageState extends State<MoviesPage> {
  late Future<List<dynamic>> futureMovies;

  @override
  void initState() {
    super.initState();
    futureMovies = ApiService.getMovies();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<dynamic>>(
      future: futureMovies,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        if (snapshot.hasError) {
          return Center(
            child: Text(
              "Terjadi Error:\n${snapshot.error}",
              textAlign: TextAlign.center,
            ),
          );
        }

        if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return const Center(
            child: Text("Data movie kosong"),
          );
        }

        final movies = snapshot.data!;

        return ListView.builder(
          itemCount: movies.length,
          itemBuilder: (context, index) {
            final movie = movies[index];

            return Card(
              margin: const EdgeInsets.symmetric(
                horizontal: 10,
                vertical: 5,
              ),
              child: ListTile(
                leading: const CircleAvatar(
                  child: Icon(Icons.movie),
                ),
                title: Text(movie["title"] ?? "-"),
                subtitle: Text("Tahun : ${movie["year"] ?? "-"}"),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () {
                  widget.onMovieTap({
                    "title": movie["title"],
                    "year": movie["year"],
                  });

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        "${movie["title"]} ditambahkan ke Riwayat",
                      ),
                    ),
                  );
                },
              ),
            );
          },
        );
      },
    );
  }
}