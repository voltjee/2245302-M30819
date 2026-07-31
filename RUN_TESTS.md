# Test Plan

## 1. Purpose

This file lists the checks for the app. The links between requirements and tests are kept in `docs/06_TRACEABILITY_MATRIX.md`, so the tables here stay simple.


## 2. Test setup

- Flutter with Dart `>=3.8.0`
- Microsoft Edge
- Project folder contains `pubspec.yaml`
- Default fictional sample data

Run the automated tests with:

```powershell
flutter pub get
flutter test
```

Run the app for manual tests with:

```powershell
flutter run -d edge
```

## 3. How to use this plan

Run the automated tests and check the manual items in the tables below. Keep screenshots or short video timestamps as evidence for the final report.

## 4. Test data

| Data | Value |
|---|---|
| Valid student name | `Alex Student` |
| Valid email | `alex@example.com` |
| Invalid email | `alex@` |
| Valid weekday | A future Monday to Friday within 60 days |
| Weekend | A future Saturday or Sunday |
| Valid times | `09:00`, `09:30`, `16:30`, `17:00` |
| Invalid times | `08:30`, `09:15`, `17:30` |
| Search match | `Accessibility` |
| Search no match | `unknown subject 123` |

## 5. Staff profiles and editing

| No. | What to test | Expected result | Method |
|---:|---|---|---|
| 1 | Open Student mode and Browse. | Staff profile cards are shown. | Widget/manual |
| 2 | Select a staff card. | The full staff profile opens. | Widget/manual |
| 3 | Open a staff profile. | Areas of interest are shown. | Manual |
| 4 | Open a staff profile. | Project ideas are shown. | Manual |
| 5 | Add an interest with a valid name and description. | The interest is saved and shown. | Unit/manual |
| 6 | Submit an empty interest name. | A clear error is shown. Nothing is saved. | Manual |
| 7 | Edit an existing interest. | The new values are shown. | Unit/manual |
| 8 | Select Delete, then cancel. | The interest stays. | Manual |
| 9 | Select Delete, then confirm. | The interest is removed. | Unit/manual |
| 10 | Add a project with valid values. | The project is saved and shown. | Unit/manual |
| 11 | Submit missing or too-short project values. | A clear error is shown. Nothing is saved. | Manual |
| 12 | Edit an existing project. | The project shows the new values. | Unit/manual |
| 13 | Select Delete, then cancel. | The project stays. | Manual |
| 14 | Select Delete, then confirm. | The project is removed. | Unit/manual |
| 15 | Add, edit or delete profile data. | The screen updates without restarting the app. | Manual |

## 6. Search and favourites

| No. | What to test | Expected result | Method |
|---:|---|---|---|
| 16 | Search with an exact staff name. | The matching profile is shown. | Unit/widget |
| 17 | Search with partial text and different letter case. | Matching profiles are shown. | Unit/widget |
| 18 | Search by area, project title or technology. | Matching profiles are shown. | Unit/widget |
| 19 | Search for unknown text. | An empty-state message is shown. | Widget/manual |
| 20 | Select an area filter. | Only profiles with that area are shown. | Unit/manual |
| 21 | Clear the filter. | All profiles are shown again. | Unit/manual |
| 22 | Add a profile to favourites. | It appears on the Favourites page. | Unit/widget |
| 23 | Remove the profile from favourites. | It disappears from Favourites. | Unit/widget |

## 7. Meeting booking

| No. | What to test | Expected result | Method |
|---:|---|---|---|
| 24 | Enter valid meeting details. Review and confirm them. | One Pending request is created with the correct details. | Unit/widget/manual |
| 25 | Leave the student name empty. | The request is blocked and an error is shown. | Manual |
| 26 | Enter an invalid email. | The request is blocked and an error is shown. | Unit/manual |
| 27 | Choose a past time or a time less than 30 minutes away. | The request is blocked. | Unit/manual |
| 28 | Choose a date over 60 days ahead. | The request is blocked. | Unit/manual |
| 29 | Choose Saturday or Sunday. | The request is blocked. | Unit/manual |
| 30 | Choose `08:30`, `09:15` or `17:30`. | The request is blocked. | Unit/manual |
| 31 | Choose a valid 30-minute weekday slot from 09:00 to 17:00. | The request can continue to confirmation. | Unit/manual |
| 32 | Book a slot, then try the same staff member and time again. | The second request is blocked. | Unit |
| 33 | Use the same student email and staff member twice in one week. | The second active request is blocked. | Unit |
| 34 | Open the final confirmation, then choose Back. | No request is created and the form stays open. | Widget/manual |
| 35 | Open the final confirmation, then choose Confirm and send. | One Pending request is created. | Widget/manual |

## 8. Capacity

The maximum supervised-student count is also the weekly meeting capacity. The app does not store two separate limits.

| No. | What to test | Expected result | Method |
|---:|---|---|---|
| 36 | Check every sample profile. | Weekly meeting capacity equals maximum supervised students for each profile. | Unit/inspection |
| 37 | Fill all weekly meeting slots for one staff member. | Another request in the same week is blocked. | Unit |
| 38 | Set current supervisees equal to the maximum. | New meeting requests are blocked by supervision capacity. | Unit/manual |
| 39 | Change maximum supervised students to a valid value. | The weekly meeting capacity changes to the same value. | Unit/manual |
| 40 | Enter `0` or `21` as the maximum. | The change is blocked. | Unit/manual |
| 41 | Enter current supervisees above the maximum. | The change is blocked. | Unit/manual |
| 42 | Check the sample data. | Every staff member has at least one free supervision place. | Unit/inspection |

## 9. Staff meeting management

| No. | What to test | Expected result | Method |
|---:|---|---|---|
| 43 | Open Manage after a booking. | The request and status totals are shown. | Widget/manual |
| 44 | Create a new request. | Its first status is Pending. | Unit |
| 45 | Change Pending to Confirmed. | The status and totals update. The slot stays reserved. | Unit/widget |
| 46 | Change a request to Rejected. | The status and totals update. | Unit/widget |
| 47 | Change a request to Completed. | The status and totals update. | Unit/widget |
| 48 | Select the current status again. | No duplicate change is made. | Unit/manual |
| 49 | Reject a request, then use the same slot again. | The new request is allowed. | Unit |
| 50 | Complete a meeting, then use the same slot again. | The record stays in history and the slot is free. | Unit/manual |
| 51 | Compare weekly counts before and after rejection. | Rejected meetings do not count towards weekly capacity. | Unit |

## 10. Student Dashboard and booking hours

| No. | What to test | Expected result | Method |
|---:|---|---|---|
| 52 | Open Dashboard before any booking. | An empty message is shown. | Widget/manual |
| 53 | Create a booking and open Dashboard. | Student, staff, project, date, time and status are shown. | Unit/widget |
| 54 | Change the meeting status in Staff mode and return to Dashboard. | The new status is shown. | Widget/manual |
| 55 | Create bookings with the current demo student email. | Status totals match the visible bookings. | Unit/manual |
| 56 | Open Browse, Favourites, Dashboard and Manage. | The booking-hours note stays at the bottom. | Widget/manual |
| 57 | Read the note. | It says Monday–Friday, 09:00–17:00, with no weekend booking. | Widget/manual |

## 11. Quality checks

| No. | What to test | Expected result | Method |
|---:|---|---|---|
| 58 | Run `flutter run -d edge`. | The app starts in Microsoft Edge. | Manual |
| 59 | Test narrow and wide browser sizes. | Content remains readable and no overflow is shown. | Manual |
| 60 | Use search and filters with the sample data. | Results update without a clear delay. | Manual/unit |
| 61 | Submit invalid forms and booking values. | Clear messages are shown and the app does not crash. | Manual/unit |
| 62 | Check the `lib` folders. | UI, controller, models and repository are separate. | Inspection |
| 63 | Check names and emails in `seed_data.dart`. | All sample people and contact details are fictional. | Inspection |
| 64 | Run all automated tests. | Flutter reports that all tests passed. | Automated |

## 12. Partition and boundary testing

| Input | Invalid partition | Valid partition | Boundary values |
|---|---|---|---|
| Interest name | Empty or spaces | Normal text | Empty / one visible character |
| Interest description | Less than 10 characters | 10 or more characters | 9 / 10 characters |
| Project summary | Less than 20 characters | 20 or more characters | 19 / 20 characters |
| Search | No matching text | Exact, partial, mixed case | Empty search |
| Student name | Empty or one character | Two or more characters | 1 / 2 characters |
| Email | Missing `@` or domain | Normal email format | `alex@` / `alex@example.com` |
| Meeting date | Past, weekend, over 60 days | Future weekday within 60 days | Today / 60 days / 61 days |
| Meeting time | Before 09:00, invalid minutes, after 17:00 | `:00` or `:30` from 09:00 to 17:00 | 08:30 / 09:00 / 17:00 / 17:30 |
| Maximum capacity | 0 or above 20 | 1 to 20 | 0 / 1 / 20 / 21 |
| Current supervisees | Negative or above maximum | 0 to maximum | -1 / 0 / maximum / maximum + 1 |
| Meeting status | No unsupported value exists in the enum | Pending, Confirmed, Rejected, Completed | Same-status update |
| Confirmation | Back | Confirm and send | No request / one request |
| Dashboard | No current student booking | One or more matching bookings | Empty / one booking |

## 13. Automated test files

- `test/app_controller_test.dart` checks controller rules, CRUD, search, favourites, booking, capacity, dashboard data and status changes.
- `test/widget_test.dart` checks the main screens, booking confirmation, Dashboard, booking hours and the status selector.

## 14. Evidence to keep

Before submission, keep:

1. A screenshot of the final `flutter test` output.
2. Screenshots or video timestamps for important manual tests.
3. Notes for any failed test and the fix that was made.
