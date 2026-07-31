# up2245302

Supervisor Finder is a Flutter prototype for the M30819 referral/deferral assignment.

## Open in VS Code

1. Extract `up2245302.zip`.
2. Open the first folder named `up2245302` in VS Code.
3. The folder already contains `pubspec.yaml`, `lib`, `test`, `docs` and `web`.

Run the app by double-clicking:

```text
START_APP.bat
```

You can also open the VS Code Run panel and select:

```text
Run up2245302 in Edge
```

Or use the terminal:

```powershell
flutter pub get
flutter run -d edge
```

## Project links

- Demo video: https://youtu.be/yLO7aWphynA
- GitHub repository: https://github.com/voltjee/2245302-M30819

## Features

- Browse staff profiles, interests and project ideas.
- Add, edit and delete interests and project ideas.
- Search, filter and save favourite profiles.
- Request and confirm a project discussion meeting.
- View meetings in the Student Dashboard.
- Change meeting status in Staff mode.
- Use one shared capacity number for supervised students and weekly meetings.

Meeting status can be `Pending`, `Confirmed`, `Rejected` or `Completed`.

Bookings are available Monday to Friday, from 09:00 to 17:00. Weekend booking is blocked.

## Tests

The full test plan is in [`RUN_TESTS.md`](RUN_TESTS.md).

Automated tests are kept in the `test` folder and can be run with:

```powershell
flutter test
```

## Folders

```text
lib/controllers/     App state and rules
lib/data/            Sample data
lib/models/          Data models
lib/repositories/    Data storage
lib/screens/         App pages
lib/widgets/         Reusable UI parts
test/                Automated tests
docs/                Report notes
```

## Notes

- All names and emails are fictional.
- Data is kept in memory and resets after restart.
- The app has no login or real database.
- Search, booking, Dashboard, capacity and meeting status are extra prototype features.

The report draft is in [`docs/REPORT_DRAFT.md`](docs/REPORT_DRAFT.md).
