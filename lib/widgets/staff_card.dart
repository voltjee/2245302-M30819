import 'package:flutter/material.dart';
import 'package:up2245302/models/staff_profile.dart';

// Staff profile card.
class StaffCard extends StatelessWidget {
  static const double preferredHeight = 460;

  const StaffCard({
    required this.profile,
    required this.isFavourite,
    required this.onOpen,
    required this.onToggleFavourite,
    super.key,
  });

  final StaffProfile profile;
  final bool isFavourite;
  final VoidCallback onOpen;
  final VoidCallback onToggleFavourite;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Card(
      child: InkWell(
        onTap: onOpen,
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: 28,
                    backgroundColor: colorScheme.primaryContainer,
                    child: Text(
                      profile.initials,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            color: colorScheme.onPrimaryContainer,
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          profile.name,
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                        ),
                        const SizedBox(height: 2),
                        Text(profile.department),
                      ],
                    ),
                  ),
                  IconButton(
                    tooltip: isFavourite
                        ? 'Remove from favourites'
                        : 'Add to favourites',
                    onPressed: onToggleFavourite,
                    icon: Icon(
                      isFavourite ? Icons.favorite : Icons.favorite_border,
                      color: isFavourite ? colorScheme.error : null,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Text(
                profile.bio,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 14),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: profile.areas
                    .take(3)
                    .map((area) => Chip(label: Text(area.name)))
                    .toList(),
              ),
              const Spacer(),
              const SizedBox(height: 14),
              Row(
                children: [
                  Icon(Icons.lightbulb_outline, size: 18, color: colorScheme.primary),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      '${profile.availableProjectCount} available project idea${profile.availableProjectCount == 1 ? '' : 's'}',
                    ),
                  ),
                  TextButton.icon(
                    onPressed: onOpen,
                    icon: const Icon(Icons.arrow_forward),
                    label: const Text('View profile'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
