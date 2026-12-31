import 'package:flutter/material.dart';
import 'package:pjam_movie_tracker/models/cast_member.dart';

class CastCard extends StatelessWidget {
  final CastMember member;

  const CastCard({super.key, required this.member});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 100,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Container(
              width: 100,
              height: 120,
              color: Theme.of(context).colorScheme.surfaceContainer,
              child: member.profileUrl == null
                  ? const Icon(Icons.person, size: 40)
                  : Image.network(member.profileUrl!, fit: BoxFit.cover),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            member.name,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
          ),
          Text(
            member.character,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 12,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
