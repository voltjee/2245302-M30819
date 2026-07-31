# Student Dashboard

The student dashboard is an extra feature in this prototype.

## What it shows

After a successful booking, the app keeps the student name and email for the current session.

The Dashboard shows:

- the student name and email;
- the staff member;
- the project idea;
- the meeting date and time;
- the current meeting status;
- totals for Pending, Confirmed, Rejected and Completed.

If no meeting has been booked, the page shows an empty message.

## Booking hours

A note is shown at the bottom of the app:

> Meeting bookings: Monday to Friday, 09:00–17:00. Weekend bookings are not available.

The booking form also blocks Saturday and Sunday.

## Current limit

The app has no login. The dashboard uses the email from the latest successful booking in the current session. A real app should use the signed-in student account.

## Code

- Dashboard: `lib/screens/student_dashboard_screen.dart`
- Student booking data: `lib/controllers/app_controller.dart`
- Bottom note: `lib/widgets/booking_hours_notice.dart`
- Tests: `test/app_controller_test.dart`, `test/widget_test.dart`

Related requirements: `FR-E17`, `FR-E18`.
