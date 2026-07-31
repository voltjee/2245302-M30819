# Meeting Status

Meeting booking and status are extra features in this prototype.

## Status rules

| Status | Meaning | Keeps the slot | Counts in the weekly meeting capacity |
|---|---|---:|---:|
| Pending | Staff has not decided yet | Yes | Yes |
| Confirmed | Staff accepted the request | Yes | Yes |
| Rejected | Staff declined the request | No | No |
| Completed | The meeting took place | No | Yes |

## How it works

1. A student enters valid meeting details.
2. The app shows a confirmation summary.
3. The student confirms and sends the request.
4. The request starts as `Pending`.
5. Staff opens the request in Manage.
6. Staff chooses a status.
7. The app updates the request, totals and slot availability.

## Code files

- Model: `lib/models/meeting_booking.dart`
- Rules: `lib/controllers/app_controller.dart`
- Staff page: `lib/screens/manage_profile_screen.dart`
- Student form: `lib/widgets/booking_form_dialog.dart`

Related requirements: `FR-E12`, `FR-E14`, `FR-E15`, `FR-E16`.
