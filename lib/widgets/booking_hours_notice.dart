import 'package:flutter/material.dart';

// Booking hours shown across the app.
class BookingHoursNotice extends StatelessWidget {
  const BookingHoursNotice({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Material(
      color: colors.surfaceContainerLow,
      child: Container(
        key: const Key('bookingHoursNotice'),
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          border: Border(top: BorderSide(color: colors.outlineVariant)),
        ),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.schedule_outlined, size: 18),
            SizedBox(width: 8),
            Flexible(
              child: Text(
                'Meeting bookings: Monday to Friday, 09:00–17:00. '
                'Weekend bookings are not available.',
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
