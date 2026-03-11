import 'package:flutter/material.dart';
import '../models/movie_model.dart';
import 'movie_detail_page.dart';

class MovieListPage extends StatefulWidget {
  final String username;

  const MovieListPage({super.key, required this.username});

  @override
  State<MovieListPage> createState() => _MovieListPageState();
}

class _MovieListPageState extends State<MovieListPage> {
  List<bool> bookmarked = List.generate(movieList.length, (index) => false);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Welcome, ${widget.username}!")),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: ListView.builder(
          itemCount: movieList.length,

          itemBuilder: (context, index) {
            MovieModel movie = movieList[index];

            return GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => MovieDetailPage(movie: movie),
                  ),
                );
              },

              child: Container(
                margin: const EdgeInsets.only(bottom: 16),

                padding: const EdgeInsets.all(12),

                decoration: BoxDecoration(
                  border: Border.all(color: Colors.black),
                ),

                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    /// POSTER
                    Container(
                      width: 70,
                      height: 90,
                      color: Colors.grey[300],

                      child: Image.network(movie.imgUrl, fit: BoxFit.cover),
                    ),

                    const SizedBox(width: 12),

                    /// MOVIE INFO
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: [
                          /// TITLE
                          Text(
                            "${movie.title} (${movie.year})",
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),

                          const SizedBox(height: 4),

                          /// GENRE
                          Text(
                            movie.genre,
                            style: const TextStyle(color: Colors.grey),
                          ),

                          const SizedBox(height: 6),

                          /// RATING
                          Row(
                            children: [
                              const Icon(
                                Icons.star,
                                color: Colors.orange,
                                size: 18,
                              ),

                              const SizedBox(width: 6),

                              Text("Rating ${movie.rating}/10"),
                            ],
                          ),
                        ],
                      ),
                    ),

                    /// BOOKMARK
                    IconButton(
                      icon: Icon(
                        Icons.bookmark,
                        color: bookmarked[index] ? Colors.blue : Colors.black,
                      ),

                      onPressed: () {
                        setState(() {
                          bookmarked[index] = !bookmarked[index];
                        });

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              bookmarked[index]
                                  ? "${movie.title} added to list"
                                  : "${movie.title} removed from list",
                            ),
                            duration: const Duration(seconds: 1),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
