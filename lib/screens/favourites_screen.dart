import 'package:flutter/material.dart';
import 'package:up2245302/app.dart';
import 'package:up2245302/screens/staff_detail_screen.dart';
import 'package:up2245302/widgets/empty_state.dart';
import 'package:up2245302/widgets/staff_card.dart';

// Favourite profiles.
class FavouritesScreen extends StatelessWidget {
  const FavouritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = AppScope.of(context);
    final profiles = controller.favouriteProfiles;

    if (profiles.isEmpty) {
      return const EmptyState(
        icon: Icons.favorite_border,
        title: 'No favourite supervisors yet',
        message:
            'Use the heart button while browsing to create a shortlist of supervisors.',
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth >= 1050
            ? 3
            : constraints.maxWidth >= 680
                ? 2
                : 1;
        return GridView.builder(
          padding: const EdgeInsets.all(16),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: columns,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            mainAxisExtent: StaffCard.preferredHeight,
          ),
          itemCount: profiles.length,
          itemBuilder: (context, index) {
            final profile = profiles[index];
            return StaffCard(
              profile: profile,
              isFavourite: true,
              onToggleFavourite: () => controller.toggleFavourite(profile.id),
              onOpen: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => StaffDetailScreen(profileId: profile.id),
                ),
              ),
            );
          },
        );
      },
    );
  }
}
