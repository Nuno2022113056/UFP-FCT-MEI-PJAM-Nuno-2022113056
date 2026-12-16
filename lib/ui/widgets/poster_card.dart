import 'package:flutter/material.dart';
import 'package:pjam_movie_tracker/models/movie.dart';
import 'package:pjam_movie_tracker/ui/app_theme.dart';

class PosterCard extends StatelessWidget {
  final Movie movie;

  const PosterCard({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 130,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: AspectRatio(
              aspectRatio: 2 / 3,
              child: movie.posterUrl == null
                  ? Container(
                      color: AppTheme.card,
                      child: const Icon(Icons.movie),
                    )
                  : Image.network(movie.posterUrl!, fit: BoxFit.cover),
            ),
          ),
          const SizedBox(height: 6),
          Text(movie.title, maxLines: 1, overflow: TextOverflow.ellipsis),
        ],
      ),
    );
  }
}
