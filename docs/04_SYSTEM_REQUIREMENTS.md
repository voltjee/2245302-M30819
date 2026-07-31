# System Requirements

## Main functional requirements

| ID | Requirement | Linked user requirement |
|---|---|---|
| FR-M01 | Show a list of staff profiles. | UR-M01 |
| FR-M02 | Open a selected staff profile. | UR-M01 |
| FR-M03 | Show the staff member's interests. | UR-M02 |
| FR-M04 | Show the staff member's project ideas. | UR-M03 |
| FR-M05 | Add a new area of interest. | UR-M04 |
| FR-M06 | Edit an area of interest. | UR-M05 |
| FR-M07 | Delete an area of interest. | UR-M06 |
| FR-M08 | Add a new project idea. | UR-M07 |
| FR-M09 | Edit a project idea. | UR-M08 |
| FR-M10 | Delete a project idea. | UR-M09 |
| FR-M11 | Update the screen after a change is saved. | UR-M04–UR-M09 |

## Extra functional requirements

| ID | Requirement | Linked user requirement |
|---|---|---|
| FR-E01 | Search profiles using partial, case-insensitive text. | UR-E01 |
| FR-E02 | Filter profiles by area of interest. | UR-E01 |
| FR-E03 | Add or remove a profile from favourites. | UR-E01 |
| FR-E04 | Check required fields before saving. | UR-E01–UR-E05 |
| FR-E05 | Ask for confirmation before deleting data. | UR-M06, UR-M09 |
| FR-E06 | Provide Student and Staff demo modes without login. | UR-M01–UR-E05 |
| FR-E07 | Let a student request a meeting for a project idea. | UR-E02 |
| FR-E08 | Save the student's name, email, project, date and time. | UR-E02 |
| FR-E09 | Only allow future weekday slots from 09:00 to 17:00. Slots are 30 minutes and can be booked up to 60 days ahead. | UR-E02 |
| FR-E10 | Block duplicate slots and more than one active request with the same staff member in one week. | UR-E02 |
| FR-E11 | Use the maximum supervised-student count as the weekly meeting capacity. Block bookings when either capacity is full. | UR-E04 |
| FR-E12 | Show meeting requests and status totals in Staff mode. | UR-E03 |
| FR-E13 | Let staff change the maximum supervised-student count from 1 to 20. The weekly meeting capacity must update to the same number. | UR-E04 |
| FR-E14 | Create new requests as Pending. Staff can change the status. | UR-E05 |
| FR-E15 | Rejected and Completed meetings free the time slot. Rejected meetings do not count towards weekly meeting capacity. | UR-E05 |
| FR-E16 | Show a summary and ask for final confirmation before creating a meeting request. | UR-E06 |
| FR-E17 | Show the current demo student's meeting requests, details and status in a dashboard. | UR-E07 |
| FR-E18 | Show that bookings run Monday to Friday, 09:00–17:00, and are not available at weekends. | UR-E08 |

## Non-functional requirements

| ID | Requirement | Check |
|---|---|---|
| NFR-01 | The app must run in Microsoft Edge. | Launch the app |
| NFR-02 | The layout must work at different browser widths. | Resize the window |
| NFR-03 | Search and filters should update without a clear delay for the sample data. | Manual and controller tests |
| NFR-04 | Invalid input must show a clear message and must not crash the app. | Invalid-input tests |
| NFR-05 | UI, rules, models and storage must be in separate folders. | Code inspection |
| NFR-06 | The project must use fictional sample data. | Data inspection |

## Current limits

Data is stored in memory and resets after restart. Login, a real database and notifications are not included.
