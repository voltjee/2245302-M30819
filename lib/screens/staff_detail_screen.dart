import 'package:flutter/material.dart';
import 'package:up2245302/app.dart';
import 'package:up2245302/widgets/booking_form_dialog.dart';

// Full staff profile.
class StaffDetailScreen extends StatelessWidget {
  const StaffDetailScreen({required this.profileId, super.key});

  final String profileId;

  @override
  Widget build(BuildContext context) {
    final controller = AppScope.of(context);
    final profile = controller.profileById(profileId);
    final colorScheme = Theme.of(context).colorScheme;
    final remainingMeetings = controller.remainingMeetingSlotsForWeek(
      profile.id,
      DateTime.now(),
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Staff profile'),
        actions: [
          IconButton(
            tooltip: controller.isFavourite(profile.id)
                ? 'Remove from favourites'
                : 'Add to favourites',
            onPressed: () => controller.toggleFavourite(profile.id),
            icon: Icon(
              controller.isFavourite(profile.id)
                  ? Icons.favorite
                  : Icons.favorite_border,
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 920),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CircleAvatar(
                              radius: 42,
                              backgroundColor: colorScheme.primaryContainer,
                              child: Text(
                                profile.initials,
                                style: Theme.of(context)
                                    .textTheme
                                    .headlineMedium
                                    ?.copyWith(
                                      color: colorScheme.onPrimaryContainer,
                                      fontWeight: FontWeight.bold,
                                    ),
                              ),
                            ),
                            const SizedBox(width: 20),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    profile.name,
                                    style: Theme.of(context)
                                        .textTheme
                                        .headlineSmall
                                        ?.copyWith(fontWeight: FontWeight.bold),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    profile.department,
                                    style: Theme.of(context).textTheme.titleMedium,
                                  ),
                                  const SizedBox(height: 12),
                                  Wrap(
                                    spacing: 16,
                                    runSpacing: 8,
                                    children: [
                                      _ContactItem(
                                        icon: Icons.email_outlined,
                                        text: profile.email,
                                      ),
                                      _ContactItem(
                                        icon: Icons.location_on_outlined,
                                        text: profile.officeLocation,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 22),
                        Text(profile.bio),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Wrap(
                      spacing: 24,
                      runSpacing: 16,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        _StatusItem(
                          icon: Icons.groups_outlined,
                          label: 'Supervision places',
                          value: '${profile.remainingSupervisionPlaces} of '
                              '${profile.supervisionCapacity} available',
                        ),
                        _StatusItem(
                          icon: Icons.event_available_outlined,
                          label: 'Weekly meeting availability',
                          value: '$remainingMeetings of '
                              '${profile.weeklyMeetingLimit} slots this week',
                        ),
                        FilledButton.icon(
                          key: const Key('bookMeetingButton'),
                          onPressed: profile.isAcceptingStudents &&
                                  remainingMeetings > 0
                              ? () => _bookMeeting(context, profile.id)
                              : null,
                          icon: const Icon(Icons.calendar_month_outlined),
                          label: Text(
                            profile.isAcceptingStudents
                                ? 'Book discussion'
                                : 'Capacity reached',
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  'Areas of interest',
                  style: Theme.of(context)
                      .textTheme
                      .titleLarge
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                ...profile.areas.map(
                  (area) => Card(
                    child: ListTile(
                      leading: const Icon(Icons.interests_outlined),
                      title: Text(area.name),
                      subtitle: Text(area.description),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  'Project ideas',
                  style: Theme.of(context)
                      .textTheme
                      .titleLarge
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                if (profile.projectIdeas.isEmpty)
                  const Card(
                    child: Padding(
                      padding: EdgeInsets.all(20),
                      child: Text('No project ideas have been published yet.'),
                    ),
                  )
                else
                  ...profile.projectIdeas.map(
                    (idea) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Card(
                        child: Padding(
                          padding: const EdgeInsets.all(18),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      idea.title,
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleMedium
                                          ?.copyWith(fontWeight: FontWeight.bold),
                                    ),
                                  ),
                                  Chip(
                                    avatar: Icon(
                                      idea.isAvailable
                                          ? Icons.check_circle_outline
                                          : Icons.block,
                                      size: 18,
                                    ),
                                    label: Text(
                                      idea.isAvailable
                                          ? 'Available'
                                          : 'Unavailable',
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Text(idea.summary),
                              const SizedBox(height: 14),
                              Wrap(
                                spacing: 8,
                                runSpacing: 8,
                                children: [
                                  Chip(
                                    avatar: const Icon(Icons.speed, size: 18),
                                    label: Text(idea.difficulty),
                                  ),
                                  ...idea.technologies.map(
                                    (technology) => Chip(label: Text(technology)),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _bookMeeting(BuildContext context, String staffId) async {
    final controller = AppScope.of(context);
    final booked = await showBookingFormDialog(
      context,
      profile: controller.profileById(staffId),
    );
    if (!booked || !context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Meeting request sent with Pending status.')),
    );
  }
}

class _StatusItem extends StatelessWidget {
  const _StatusItem({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon),
        const SizedBox(width: 10),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: Theme.of(context).textTheme.labelLarge),
            Text(value),
          ],
        ),
      ],
    );
  }
}

class _ContactItem extends StatelessWidget {
  const _ContactItem({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 18),
        const SizedBox(width: 6),
        Text(text),
      ],
    );
  }
}
