# Architecture

## Structure

```text
Screens and widgets
        ↓
AppController
        ↓
StaffRepository
        ↓
InMemoryStaffRepository
```

The models are used by all parts of the app.

## Main parts

| Part | Files | Job |
|---|---|---|
| UI | `screens/`, `widgets/` | Shows profiles, forms, the student dashboard and booking-hours note |
| Controller | `controllers/app_controller.dart` | Keeps app state and applies rules |
| Models | `models/` | Stores staff, interest, project and meeting data |
| Repository | `repositories/` | Hides how data is stored |
| Sample data | `data/seed_data.dart` | Provides fictional profiles |

## Why I used this design

I used a layered structure. The screens do not save data directly. They call `AppController`, and the controller uses the repository.

This keeps the code easier to read. It also makes the rules easier to test without opening the full interface.

## Limitation

The current repository only stores data in memory. A real version would need login, a database and server-side checks.
