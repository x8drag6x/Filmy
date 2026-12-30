import 'package:flutter/material.dart';
import 'package:mobile/movie.dart';

class MovieDetailsScreen extends StatelessWidget {
  const MovieDetailsScreen({super.key, required this.movie});
  final Movie movie;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(movie.name)),
      body: Padding(
        padding: EdgeInsets.all(12),
        child: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              CircleAvatar(
                backgroundImage: NetworkImage(movie.imageUrl),
                radius: 100,
              ),
              SizedBox(height: 20),
              Text(
                movie.name,
                style: TextStyle(fontSize: 35, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10),
              Text(
                '${movie.year} - ${movie.contentType}',
                style: TextStyle(fontSize: 20),
              ),
              SizedBox(height: 10),
              Divider(
                thickness: 1,
                color: Colors.grey,
                indent: 10,
                endIndent: 10,
              ),
              SizedBox(height: 10),
              movie.discription != null && movie.discription!.isNotEmpty
                  ? Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Text(
                        'About:\n\n${movie.discription}',
                        style: TextStyle(fontSize: 15),
                      ),
                    )
                  : SizedBox.shrink(),
            ],
          ),
        ),
      ),
    );
  }
}
