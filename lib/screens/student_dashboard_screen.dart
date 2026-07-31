import 'package:flutter/material.dart';
import 'package:up2245302/app.dart';
import 'package:up2245302/models/meeting_booking.dart';
import 'package:up2245302/utils/date_time_format.dart';
import 'package:up2245302/widgets/empty_state.dart';

// Meetings for the current demo student.
class StudentDashboardScreen extends StatelessWidget {
  const StudentDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = AppScope.of(context);
    final bookings = controller.currentStudentBookings;
    final studentEmail = controller.currentStudentEmail;

    if (studentEmail == null || bookings.isEmpty) {
      return const EmptyState(
        icon: Icons.event_note_outlined,
        title: 'No meeting requests yet',
        message:
            'Book a project discussion first. Your latest booking will appear here with its current status.',
      );
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 920),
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
                        'Current student',
                        style: Theme.of(context)
                            .textTheme
                            .headlineSmall
                            ?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        controller.currentStudentName ?? 'Student',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      Text(studentEmail),
                      const SizedBox(height: 16),
                      Wrap(
                        spacing: 12,
                        runSpacing: 12,
                        children: BookingStatus.values
                            .map(
                              (status) => _StatusCount(
                                status: status,
                                count: controller.currentStudentBookingCount(
                                  status,
                                ),
                              ),
                            )
                            .toList(growable: false),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'My meetings',
                style: Theme.of(context)
                    .textTheme
                    .titleLarge
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              ...bookings.map(
                (booking) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: _StudentMeetingCard(booking: booking),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StudentMeetingCard extends StatelessWidget {
  const _StudentMeetingCard({required this.booking});

  final MeetingBooking booking;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    booking.staffName,
                    style: Theme.of(context)
                        .textTheme
                        .titleMedium
                        ?.copyWith(fontWeight: FontWeight.bold),
                  ),
                ),
                _StatusChip(status: booking.status),
              ],
            ),
            const SizedBox(height: 12),
            _DetailRow(
              icon: Icons.calendar_month_outlined,
              text: '${formatWeekday(booking.dateTime)}, '
                  '${formatDateTime(booking.dateTime)}',
            ),
            const SizedBox(height: 8),
            _DetailRow(
              icon: Icons.lightbulb_outline,
              text: booking.projectIdeaTitle,
            ),
            const SizedBox(height: 10),
            Text(booking.status.description),
          ],
        ),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 20),
        const SizedBox(width: 8),
        Expanded(child: Text(text)),
      ],
    );
  }
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({required this.status});

  final BookingStatus status;

  @override
  Widget build(BuildContext context) {
    return Chip(
      avatar: Icon(_statusIcon(status), size: 18),
      label: Text(status.label),
    );
  }
}

class _StatusCount extends StatelessWidget {
  const _StatusCount({required this.status, required this.count});

  final BookingStatus status;
  final int count;

  @override
  Widget build(BuildContext context) {
    return Chip(
      avatar: Icon(_statusIcon(status), size: 18),
      label: Text('${status.label}: $count'),
    );
  }
}

IconData _statusIcon(BookingStatus status) {
  switch (status) {
    case BookingStatus.pending:
      return Icons.hourglass_top;
    case BookingStatus.confirmed:
      return Icons.check_circle_outline;
    case BookingStatus.rejected:
      return Icons.cancel_outlined;
    case BookingStatus.completed:
      return Icons.task_alt;
  }
}
