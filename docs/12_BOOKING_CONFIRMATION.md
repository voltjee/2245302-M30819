# Booking Confirmation

Booking confirmation is an extra feature in this prototype.

## Flow

1. The student fills in the meeting form.
2. The app checks the input and booking rules.
3. The app shows the staff member, student details, project, date and time.
4. The student chooses **Back** or **Confirm and send**.
5. The request is only created after final confirmation.

After final confirmation, the new request starts as `Pending`.

## Code

- Form and confirmation dialog: `lib/widgets/booking_form_dialog.dart`
- Booking rules: `lib/controllers/app_controller.dart`
- Widget test: `test/widget_test.dart`

Related requirement: `FR-E16`.
