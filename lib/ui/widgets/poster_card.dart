import 'package:flutter/material.dart';
import 'package:pjam_movie_tracker/models/movie.dart';
import 'package:pjam_movie_tracker/ui/app_theme.dart';
import 'package:pjam_movie_tracker/ui/pages/movie_detail_page.dart';

class PosterCard extends StatelessWidget {
  final Movie movie;
  final int? rating;

  const PosterCard({super.key, required this.movie, this.rating});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        SizedBox(
          width: 130,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: AspectRatio(
                  aspectRatio: 2 / 3,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      if (movie.posterUrl == null)
                        Container(
                          color: AppTheme.card,
                          child: const Icon(Icons.movie),
                        )
                      else
                        Image.network(movie.posterUrl!, fit: BoxFit.cover),
                      if (rating != null)
                        Positioned(
                          top: 6,
                          right: 6,
                          child: _RatingBadge(rating: rating!),
                        ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 6),
              Text(movie.title, maxLines: 1, overflow: TextOverflow.ellipsis),
            ],
          ),
        ),
        Positioned.fill(
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius: BorderRadius.circular(12),
              hoverColor: Colors.white10,
              splashColor: Colors.white24,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => MovieDetailPage(movie: movie),
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}

class _RatingBadge extends StatelessWidget {
  final int rating;

  const _RatingBadge({required this.rating});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
      decoration: BoxDecoration(
        color: Colors.black87,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.star, color: Colors.amber, size: 14),
          const SizedBox(width: 2),
          Text(
            '$rating',
            style: const TextStyle(fontSize: 12, color: Colors.white),
          ),
        ],
      ),
    );
  }
}
