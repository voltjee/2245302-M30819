# up2245302 — Supervisor Finder Report Draft

## Chapter 1: Problem Specification

### 1.1 Requirements elicitation

I used the official M30819 assessment brief as the main source of requirements. I read the problem definition and marked the parts that describe users, data and actions.

I then gave the main statements evidence IDs. After that, I grouped them into staff profiles, interests and project ideas. These groups were used to write the user and system requirements.

I did not carry out interviews, surveys or observations. Because of this, search, favourites, booking, the student dashboard, shared staff capacity and meeting status are listed as extra design features. They are not presented as results from user research.

More detail is in:

- `01_SOURCE_EVIDENCE.md`
- `02_REQUIREMENTS_ELICITATION.md`

### 1.2 User requirements

The main student requirements are to browse staff profiles and view interests and project ideas.

The main staff requirements are to add, edit and delete interests and project ideas.

The full table is in `03_USER_REQUIREMENTS.md`.

### 1.3 System requirements

The system requirements explain what the app must do. They are split into two groups:

- requirements taken from the brief;
- extra features added to the prototype.

The full list is in `04_SYSTEM_REQUIREMENTS.md`. The links between evidence, code and tests are in `06_TRACEABILITY_MATRIX.md`.

## Chapter 2: Design

### 2.1 Architecture

The app uses a layered structure.

The screens and widgets show the interface. `AppController` keeps the app state and handles the main rules. The models store staff, project, interest and meeting data. The repository hides the storage method.

This makes the code easier to understand and test. The current app uses memory-only storage, so all changes reset when the app closes.

The architecture diagram is in `07_ARCHITECTURE.md`.

### 2.2 Use cases

The project includes use cases for:

- browsing staff profiles;
- viewing a profile;
- adding, editing and deleting interests;
- adding, editing and deleting project ideas;
- requesting a meeting;
- changing meeting status;
- viewing booked meetings in the student dashboard.

The full use cases are in `08_USE_CASES.md`.

## Chapter 3: Implementation

### 3.1 Demo

**Video link:** https://youtu.be/yLO7aWphynA

The video shows the main assignment features first. It then shows search, favourites, booking confirmation, the student dashboard, shared capacity and meeting status.


### 3.2 Code repository

**GitHub link:** https://github.com/voltjee/2245302-M30819

The code is split into controllers, models, repositories, screens and widgets.

The project uses fictional data. It does not include login, a real database or notifications.

## Chapter 4: Testing

The project uses unit tests, widget tests and manual checks.

The test plan links the requirements to expected results. It also tests valid and invalid input for text fields, dates, times, shared capacity, booking confirmation, the student dashboard and meeting status.

The full plan is in `RUN_TESTS.md` in the project root.

Before submission, add the real `flutter test` result. Do not mark a manual test as passed unless it was actually checked.

## Conclusion

The prototype covers the main functions from the brief. Students can view staff profiles, interests and project ideas. Staff can manage interests and projects.

The prototype also includes search, favourites, meeting booking with a confirmation step, a student dashboard, booking-hours information, shared staff capacity and meeting status. These are extra features.

The main limits are no direct user research, no login, no permanent storage and no notifications.
