# Use Cases

## Diagram

```mermaid
flowchart LR
    Student([Student]) --> UC1[Browse staff profiles]
    Student --> UC2[View staff profile]
    Student --> UC7[Request a meeting]
    Student --> UC9[View student dashboard]

    Staff([Staff member]) --> UC3[Add an interest]
    Staff --> UC4[Edit or delete an interest]
    Staff --> UC5[Add a project idea]
    Staff --> UC6[Edit or delete a project idea]
    Staff --> UC8[Change meeting status]
    Staff --> UC10[Manage shared capacity]
```

## UC-01: Browse staff profiles

**Actor:** Student  
**Before:** The app is open in Student mode.  
**After:** Staff profiles are shown.

**Steps**

1. The student opens Browse.
2. The app loads the profiles.
3. The app shows the profile cards.

**Other result:** If nothing matches the search or filter, the app shows an empty message.

## UC-02: View a staff profile

**Actor:** Student  
**Before:** A staff card is visible.  
**After:** The full profile is open.

**Steps**

1. The student selects a profile.
2. The app shows the staff details.
3. The app shows interests and project ideas.

## UC-03: Add an area of interest

**Actor:** Staff member  
**Before:** Staff mode and the Manage page are open.  
**After:** The new interest is shown.

**Steps**

1. Staff selects **Add area**.
2. The app opens a form.
3. Staff enters a name and description.
4. The app checks the input and saves it.

**Other result:** Invalid input is not saved. The form shows an error.

## UC-04: Edit or delete an area of interest

**Actor:** Staff member  
**Before:** An interest exists.  
**After:** The interest is changed or removed.

**Edit steps**

1. Staff selects Edit.
2. The app shows the current values.
3. Staff changes the values and saves them.
4. The app updates the profile.

**Delete result:** Staff selects Delete and confirms. If staff cancels, nothing changes.

## UC-05: Add a project idea

**Actor:** Staff member  
**Before:** Staff mode and the Manage page are open.  
**After:** The new project is shown.

**Steps**

1. Staff selects **Add project**.
2. The app opens the project form.
3. Staff enters the project details.
4. The app checks the input and saves the project.

**Other result:** Missing or invalid values are not saved.

## UC-06: Edit or delete a project idea

**Actor:** Staff member  
**Before:** A project idea exists.  
**After:** The project is changed or removed.

**Edit steps**

1. Staff selects Edit.
2. The app shows the current values.
3. Staff changes the values and saves them.
4. The app updates the project list.

**Delete result:** Staff confirms deletion. If staff cancels, the project stays.

## UC-07: Request a meeting

**Actor:** Student  
**Before:** A staff profile is open and the staff member has space.  
**After:** A Pending request is created.

**Steps**

1. The student selects **Book discussion**.
2. The student enters contact details, project, date and time.
3. The app checks the slot and staff limits.
4. The app shows a summary of the booking.
5. The student confirms the details.
6. The app creates the request as Pending.

**Other results:** The student can go back without booking. The app blocks an invalid email, invalid time, duplicate slot or full staff capacity.

## UC-08: Change meeting status

**Actor:** Staff member  
**Before:** A meeting request exists.  
**After:** The status and totals are updated.

**Steps**

1. Staff opens Manage.
2. The app shows the requests and totals.
3. Staff selects Pending, Confirmed, Rejected or Completed.
4. The app updates the request.

**Other result:** Choosing the same status does not change anything.

## UC-09: View student dashboard

**Actor:** Student  
**Before:** The student has sent at least one meeting request in the current app session.  
**After:** The student can see the meeting details and current status.

**Steps**

1. The student opens **Dashboard**.
2. The app uses the email from the latest successful booking.
3. The app shows the staff member, project, date, time and status.
4. The app shows status totals for Pending, Confirmed, Rejected and Completed.

**Other result:** If no booking has been made, the app shows an empty message.

The booking-hours note stays at the bottom of the app. It says that bookings are available Monday to Friday from 09:00 to 17:00. Weekend bookings are not available.
## UC-10: Manage shared capacity

**Actor:** Staff member  
**Before:** Staff mode and the Manage page are open.  
**After:** The maximum supervised-student count and weekly meeting capacity use the same saved value.

**Steps**

1. Staff selects **Edit capacity**.
2. The app shows the maximum supervised students and current supervisees.
3. Staff enters a maximum from 1 to 20.
4. The app checks that current supervisees do not exceed the maximum.
5. The app saves the maximum.
6. The weekly meeting capacity changes to the same number.

**Other result:** Invalid values are not saved.

