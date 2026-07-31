# Shared Capacity

The prototype uses one maximum value for two rules:

- maximum supervised students;
- maximum meetings in one week.

For example, if the maximum supervised students is `6`, the weekly meeting capacity is also `6`.

Staff only edit one maximum value. The app updates both rules together.

A booking is blocked when:

- the staff member has no free supervision place; or
- all weekly meeting slots have been used.

Current supervisees cannot be greater than the maximum.

## Code

- Model: `lib/models/staff_profile.dart`
- Rules: `lib/controllers/app_controller.dart`
- Settings form: `lib/widgets/capacity_settings_dialog.dart`
- Staff page: `lib/screens/manage_profile_screen.dart`
- Tests: `test/app_controller_test.dart`

Related requirements: `UR-E04`, `FR-E11`, `FR-E13`.
