import 'package:flutter/material.dart';
import 'package:up2245302/app.dart';
import 'package:up2245302/models/area_of_interest.dart';
import 'package:up2245302/models/meeting_booking.dart';
import 'package:up2245302/models/project_idea.dart';
import 'package:up2245302/utils/date_time_format.dart';
import 'package:up2245302/widgets/area_form_dialog.dart';
import 'package:up2245302/widgets/capacity_settings_dialog.dart';
import 'package:up2245302/widgets/project_idea_form_dialog.dart';

// Staff management page.
class ManageProfileScreen extends StatelessWidget {
  const ManageProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = AppScope.of(context);
    final profile = controller.currentStaff;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 980),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Demo staff account',
                        style: Theme.of(context).textTheme.labelLarge,
                      ),
                      const SizedBox(height: 8),
                      DropdownButtonFormField<String>(
                        initialValue: controller.currentStaffId,
                        decoration: const InputDecoration(
                          labelText: 'Profile being managed',
                          prefixIcon: Icon(Icons.badge_outlined),
                        ),
                        items: controller.profiles
                            .map(
                              (staff) => DropdownMenuItem(
                                value: staff.id,
                                child: Text(staff.name),
                              ),
                            )
                            .toList(),
                        onChanged: (value) {
                          if (value != null) controller.setCurrentStaff(value);
                        },
                      ),
                      const SizedBox(height: 16),
                      Text(
                        profile.name,
                        style: Theme.of(context)
                            .textTheme
                            .headlineSmall
                            ?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 4),
                      Text('${profile.department} • ${profile.email}'),
                      const SizedBox(height: 10),
                      Text(profile.bio),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              _SectionHeader(
                title: 'Capacity and meetings',
                subtitle:
                    'One maximum controls supervision and weekly meetings.',
                actionLabel: 'Edit capacity',
                actionIcon: Icons.tune,
                onPressed: () => _editLimits(context),
              ),
              const SizedBox(height: 12),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Wrap(
                    spacing: 28,
                    runSpacing: 16,
                    children: [
                      _Metric(
                        label: 'Weekly meeting capacity',
                        value: '${profile.weeklyMeetingLimit}',
                        icon: Icons.event_repeat_outlined,
                      ),
                      _Metric(
                        label: 'Current supervisees',
                        value: '${profile.currentSupervisees} / ${profile.supervisionCapacity}',
                        icon: Icons.groups_outlined,
                      ),
                      _Metric(
                        label: 'Remaining places',
                        value: '${profile.remainingSupervisionPlaces}',
                        icon: Icons.person_add_alt_outlined,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Wrap(
                    spacing: 24,
                    runSpacing: 12,
                    children: BookingStatus.values
                        .map(
                          (status) => _StatusMetric(
                            status: status,
                            count: controller.currentStaffBookingCount(status),
                          ),
                        )
                        .toList(growable: false),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              if (controller.currentStaffBookings.isEmpty)
                const _InlineEmptyMessage(
                  text: 'No project-discussion meeting requests.',
                )
              else
                ...controller.currentStaffBookings.map(
                  (booking) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: _MeetingCard(
                      booking: booking,
                      onStatusChanged: (status) {
                        if (status != null) {
                          controller.updateBookingStatus(booking.id, status);
                        }
                      },
                    ),
                  ),
                ),
              const SizedBox(height: 24),
              _SectionHeader(
                title: 'Areas of interest',
                subtitle:
                    'Add the teaching and research topics you are happy to supervise.',
                actionLabel: 'Add area',
                actionIcon: Icons.add,
                onPressed: () => _addArea(context),
              ),
              const SizedBox(height: 12),
              if (profile.areas.isEmpty)
                const _InlineEmptyMessage(
                  text: 'No areas of interest have been added.',
                )
              else
                ...profile.areas.map(
                  (area) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Card(
                      child: ListTile(
                        leading: const CircleAvatar(
                          child: Icon(Icons.interests_outlined),
                        ),
                        title: Text(area.name),
                        subtitle: Text(area.description),
                        trailing: Wrap(
                          spacing: 4,
                          children: [
                            IconButton(
                              tooltip: 'Edit area',
                              onPressed: () => _editArea(context, area),
                              icon: const Icon(Icons.edit_outlined),
                            ),
                            IconButton(
                              tooltip: 'Delete area',
                              onPressed: () => _deleteArea(context, area),
                              icon: const Icon(Icons.delete_outline),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              const SizedBox(height: 24),
              _SectionHeader(
                title: 'Project ideas',
                subtitle:
                    'Publish project proposals that students can inspect when choosing a supervisor.',
                actionLabel: 'Add project',
                actionIcon: Icons.add,
                onPressed: () => _addProject(context),
              ),
              const SizedBox(height: 12),
              if (profile.projectIdeas.isEmpty)
                const _InlineEmptyMessage(text: 'No project ideas have been added.')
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
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        idea.title,
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleMedium
                                            ?.copyWith(fontWeight: FontWeight.bold),
                                      ),
                                      const SizedBox(height: 6),
                                      Text(idea.summary),
                                    ],
                                  ),
                                ),
                                PopupMenuButton<String>(
                                  tooltip: 'Project actions',
                                  onSelected: (value) {
                                    if (value == 'edit') {
                                      _editProject(context, idea);
                                    } else if (value == 'delete') {
                                      _deleteProject(context, idea);
                                    }
                                  },
                                  itemBuilder: (context) => const [
                                    PopupMenuItem(
                                      value: 'edit',
                                      child: ListTile(
                                        leading: Icon(Icons.edit_outlined),
                                        title: Text('Edit'),
                                      ),
                                    ),
                                    PopupMenuItem(
                                      value: 'delete',
                                      child: ListTile(
                                        leading: Icon(Icons.delete_outline),
                                        title: Text('Delete'),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: [
                                Chip(label: Text(idea.difficulty)),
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
                                ...idea.technologies
                                    .map((technology) => Chip(label: Text(technology))),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              const SizedBox(height: 36),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _editLimits(BuildContext context) async {
    final controller = AppScope.of(context);
    final result = await showCapacitySettingsDialog(
      context,
      profile: controller.currentStaff,
    );
    if (result == null) return;
    controller.updateStaffLimits(
      supervisionCapacity: result.supervisionCapacity,
      currentSupervisees: result.currentSupervisees,
    );
  }

  Future<void> _addArea(BuildContext context) async {
    final controller = AppScope.of(context);
    final result = await showAreaFormDialog(context);
    if (result == null) return;
    controller.addArea(result.name, result.description);
  }

  Future<void> _editArea(BuildContext context, AreaOfInterest area) async {
    final controller = AppScope.of(context);
    final result = await showAreaFormDialog(context, initialArea: area);
    if (result == null) return;
    controller.updateArea(
      area.copyWith(name: result.name, description: result.description),
    );
  }

  Future<void> _deleteArea(BuildContext context, AreaOfInterest area) async {
    final controller = AppScope.of(context);
    final confirmed = await _confirmDelete(
      context,
      title: 'Delete area?',
      message: '“${area.name}” will be removed from the staff profile.',
    );
    if (confirmed) controller.deleteArea(area.id);
  }

  Future<void> _addProject(BuildContext context) async {
    final controller = AppScope.of(context);
    final result = await showProjectIdeaFormDialog(context);
    if (result == null) return;
    controller.addProjectIdea(
      title: result.title,
      summary: result.summary,
      difficulty: result.difficulty,
      technologies: result.technologies,
      isAvailable: result.isAvailable,
    );
  }

  Future<void> _editProject(BuildContext context, ProjectIdea idea) async {
    final controller = AppScope.of(context);
    final result = await showProjectIdeaFormDialog(context, initialIdea: idea);
    if (result == null) return;
    controller.updateProjectIdea(
      idea.copyWith(
        title: result.title,
        summary: result.summary,
        difficulty: result.difficulty,
        technologies: result.technologies,
        isAvailable: result.isAvailable,
      ),
    );
  }

  Future<void> _deleteProject(BuildContext context, ProjectIdea idea) async {
    final controller = AppScope.of(context);
    final confirmed = await _confirmDelete(
      context,
      title: 'Delete project idea?',
      message: '“${idea.title}” will be permanently removed.',
    );
    if (confirmed) controller.deleteProjectIdea(idea.id);
  }

  Future<bool> _confirmDelete(
    BuildContext context, {
    required String title,
    required String message,
  }) async {
    return await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            title: Text(title),
            content: Text(message),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: const Text('Cancel'),
              ),
              FilledButton.tonal(
                onPressed: () => Navigator.pop(context, true),
                child: const Text('Delete'),
              ),
            ],
          ),
        ) ??
        false;
  }
}

class _MeetingCard extends StatelessWidget {
  const _MeetingCard({
    required this.booking,
    required this.onStatusChanged,
  });

  final MeetingBooking booking;
  final ValueChanged<BookingStatus?> onStatusChanged;

  @override
  Widget build(BuildContext context) {
    final details = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          booking.studentName,
          style: Theme.of(context)
              .textTheme
              .titleMedium
              ?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4),
        Text(booking.studentEmail),
        const SizedBox(height: 8),
        Text('Project: ${booking.projectIdeaTitle}'),
        Text('Meeting: ${formatDateTime(booking.dateTime)}'),
        const SizedBox(height: 8),
        Text(
          booking.status.description,
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );

    final statusSelector = SizedBox(
      width: 190,
      child: DropdownButtonFormField<BookingStatus>(
        key: Key('bookingStatus-${booking.id}'),
        initialValue: booking.status,
        decoration: const InputDecoration(
          labelText: 'Meeting status',
          prefixIcon: Icon(Icons.fact_check_outlined),
        ),
        items: BookingStatus.values
            .map(
              (status) => DropdownMenuItem(
                value: status,
                child: Text(status.label),
              ),
            )
            .toList(growable: false),
        onChanged: onStatusChanged,
      ),
    );

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: LayoutBuilder(
          builder: (context, constraints) {
            if (constraints.maxWidth < 620) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const CircleAvatar(
                        child: Icon(Icons.calendar_month_outlined),
                      ),
                      const SizedBox(width: 12),
                      Expanded(child: details),
                    ],
                  ),
                  const SizedBox(height: 16),
                  statusSelector,
                ],
              );
            }

            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const CircleAvatar(
                  child: Icon(Icons.calendar_month_outlined),
                ),
                const SizedBox(width: 12),
                Expanded(child: details),
                const SizedBox(width: 20),
                statusSelector,
              ],
            );
          },
        ),
      ),
    );
  }
}

class _StatusMetric extends StatelessWidget {
  const _StatusMetric({required this.status, required this.count});

  final BookingStatus status;
  final int count;

  @override
  Widget build(BuildContext context) {
    return Chip(
      avatar: Icon(_iconForStatus(status), size: 18),
      label: Text('${status.label}: $count'),
    );
  }

  IconData _iconForStatus(BookingStatus status) {
    switch (status) {
      case BookingStatus.pending:
        return Icons.hourglass_empty;
      case BookingStatus.confirmed:
        return Icons.event_available_outlined;
      case BookingStatus.rejected:
        return Icons.event_busy_outlined;
      case BookingStatus.completed:
        return Icons.task_alt;
    }
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({
    required this.title,
    required this.subtitle,
    required this.actionLabel,
    required this.actionIcon,
    required this.onPressed,
  });

  final String title;
  final String subtitle;
  final String actionLabel;
  final IconData actionIcon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: Theme.of(context)
                    .textTheme
                    .titleLarge
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              Text(subtitle),
            ],
          ),
        ),
        const SizedBox(width: 16),
        FilledButton.icon(
          onPressed: onPressed,
          icon: Icon(actionIcon),
          label: Text(actionLabel),
        ),
      ],
    );
  }
}

class _Metric extends StatelessWidget {
  const _Metric({
    required this.label,
    required this.value,
    required this.icon,
  });

  final String label;
  final String value;
  final IconData icon;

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
            Text(
              value,
              style: Theme.of(context)
                  .textTheme
                  .titleMedium
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ],
    );
  }
}

class _InlineEmptyMessage extends StatelessWidget {
  const _InlineEmptyMessage({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            const Icon(Icons.info_outline),
            const SizedBox(width: 12),
            Expanded(child: Text(text)),
          ],
        ),
      ),
    );
  }
}
