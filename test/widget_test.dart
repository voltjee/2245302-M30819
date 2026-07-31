import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:up2245302/app.dart';
import 'package:up2245302/controllers/app_controller.dart';
import 'package:up2245302/models/meeting_booking.dart';
import 'package:up2245302/repositories/in_memory_staff_repository.dart';

void main() {
  testWidgets('student can search for a supervisor', (tester) async {
    final controller = AppController(InMemoryStaffRepository());

    await tester.pumpWidget(SupervisorFinderApp(controller: controller));
    await tester.pumpAndSettle();

    expect(find.text('Find the right supervisor'), findsOneWidget);
    expect(find.text('Dr Maya Patel'), findsOneWidget);

    await tester.enterText(
      find.byKey(const Key('browseSearchField')),
      'Accessibility',
    );
    await tester.pump();

    expect(find.text('Dr Sofia Ahmed'), findsOneWidget);
    expect(find.text('Dr Maya Patel'), findsNothing);
  });

  testWidgets('staff mode exposes profile management', (tester) async {
    final controller = AppController(InMemoryStaffRepository());
    controller.setMode(UserMode.staff);

    await tester.pumpWidget(SupervisorFinderApp(controller: controller));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Manage'));
    await tester.pumpAndSettle();

    expect(find.text('Demo staff account'), findsOneWidget);
    expect(find.text('Capacity and meetings'), findsOneWidget);
    expect(find.text('Edit capacity'), findsOneWidget);
    expect(find.text('Areas of interest'), findsOneWidget);
    expect(find.text('Project ideas'), findsOneWidget);
    expect(find.text('Add area'), findsOneWidget);
    expect(find.text('Add project'), findsOneWidget);
  });
  testWidgets('staff can update a meeting status', (tester) async {
    final controller = AppController(InMemoryStaffRepository());
    controller.bookMeeting(
      staffId: 'staff-1',
      studentName: 'Status Student',
      studentEmail: 'status@example.com',
      projectIdeaTitle: 'Own project idea',
      dateTime: DateTime(2026, 8, 4, 10, 0),
      now: DateTime(2026, 8, 3, 8, 0),
    );
    controller.setMode(UserMode.staff);

    await tester.pumpWidget(SupervisorFinderApp(controller: controller));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Manage'));
    await tester.pumpAndSettle();

    final bookingId = controller.bookings.single.id;
    expect(find.text('Status Student'), findsOneWidget);
    expect(controller.bookings.single.status, BookingStatus.pending);

    final statusDropdown = find.byKey(Key('bookingStatus-$bookingId'));
    await tester.ensureVisible(statusDropdown);
    await tester.pumpAndSettle();
    await tester.tap(statusDropdown);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Confirmed').last);
    await tester.pumpAndSettle();

    expect(controller.bookings.single.status, BookingStatus.confirmed);
  });
  testWidgets('student confirms a meeting before it is booked', (tester) async {
    final controller = AppController(InMemoryStaffRepository());

    await tester.pumpWidget(SupervisorFinderApp(controller: controller));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Dr Maya Patel'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('bookMeetingButton')));
    await tester.pumpAndSettle();

    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), 'Test Student');
    await tester.enterText(fields.at(1), 'test.student@example.com');
    await tester.tap(find.byKey(const Key('confirmBookingButton')));
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('bookingConfirmationDialog')), findsOneWidget);
    expect(find.text('Confirm meeting request'), findsOneWidget);
    expect(controller.bookings, isEmpty);

    await tester.tap(find.byKey(const Key('backToBookingButton')));
    await tester.pumpAndSettle();
    expect(controller.bookings, isEmpty);

    await tester.tap(find.byKey(const Key('confirmBookingButton')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('finalConfirmBookingButton')));
    await tester.pumpAndSettle();

    expect(controller.bookings, hasLength(1));
    expect(controller.bookings.single.status, BookingStatus.pending);
  });

  testWidgets('student dashboard shows meetings and booking hours', (tester) async {
    final controller = AppController(InMemoryStaffRepository());
    controller.bookMeeting(
      staffId: 'staff-1',
      studentName: 'Dashboard Student',
      studentEmail: 'dashboard@example.com',
      projectIdeaTitle: 'Own project idea',
      dateTime: DateTime(2026, 8, 4, 10, 0),
      now: DateTime(2026, 8, 3, 8, 0),
    );

    await tester.pumpWidget(SupervisorFinderApp(controller: controller));
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('bookingHoursNotice')), findsOneWidget);
    expect(
      find.text(
        'Meeting bookings: Monday to Friday, 09:00–17:00. '
        'Weekend bookings are not available.',
      ),
      findsOneWidget,
    );

    await tester.tap(find.text('Dashboard'));
    await tester.pumpAndSettle();

    expect(find.text('Student dashboard'), findsOneWidget);
    expect(find.text('Dashboard Student'), findsOneWidget);
    expect(find.text('dashboard@example.com'), findsOneWidget);
    expect(find.text('Dr Maya Patel'), findsOneWidget);
    expect(find.text('Pending'), findsWidgets);
  });

}
