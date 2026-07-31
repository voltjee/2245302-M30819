import 'package:flutter/material.dart';
import 'package:up2245302/app.dart';
import 'package:up2245302/models/staff_profile.dart';
import 'package:up2245302/utils/date_time_format.dart';

// Meeting form.
Future<bool> showBookingFormDialog(
  BuildContext context, {
  required StaffProfile profile,
}) async {
  return await showDialog<bool>(
        context: context,
        barrierDismissible: false,
        builder: (context) => _BookingFormDialog(profile: profile),
      ) ??
      false;
}

class _BookingFormDialog extends StatefulWidget {
  const _BookingFormDialog({required this.profile});

  final StaffProfile profile;

  @override
  State<_BookingFormDialog> createState() => _BookingFormDialogState();
}

class _BookingFormDialogState extends State<_BookingFormDialog> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  late String _selectedProject;
  late DateTime _selectedDate;
  late TimeOfDay _selectedTime;
  String? _bookingError;

  @override
  void initState() {
    super.initState();
    final availableProjects = widget.profile.projectIdeas
        .where((idea) => idea.isAvailable)
        .map((idea) => idea.title)
        .toList(growable: false);
    _selectedProject =
        availableProjects.isEmpty ? 'Own project idea' : availableProjects.first;

    final initial = _nextBookableDateTime(DateTime.now());
    _selectedDate = DateTime(initial.year, initial.month, initial.day);
    _selectedTime = TimeOfDay(hour: initial.hour, minute: initial.minute);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  DateTime get _combinedDateTime => DateTime(
        _selectedDate.year,
        _selectedDate.month,
        _selectedDate.day,
        _selectedTime.hour,
        _selectedTime.minute,
      );

  @override
  Widget build(BuildContext context) {
    final controller = AppScope.of(context);
    final projectOptions = <String>{
      ...widget.profile.projectIdeas
          .where((idea) => idea.isAvailable)
          .map((idea) => idea.title),
      'Own project idea',
    }.toList(growable: false);
    final remaining = controller.remainingMeetingSlotsForWeek(
      widget.profile.id,
      _combinedDateTime,
    );

    return AlertDialog(
      title: const Text('Request a project discussion'),
      content: SizedBox(
        width: 520,
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.profile.name,
                  style: Theme.of(context)
                      .textTheme
                      .titleMedium
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Text(
                  '${widget.profile.remainingSupervisionPlaces} supervision place(s) available • '
                  '$remaining meeting slot(s) left in the selected week',
                ),
                const SizedBox(height: 18),
                TextFormField(
                  controller: _nameController,
                  autofocus: true,
                  textInputAction: TextInputAction.next,
                  decoration: const InputDecoration(
                    labelText: 'Student name',
                    prefixIcon: Icon(Icons.person_outline),
                  ),
                  validator: (value) => value == null || value.trim().length < 2
                      ? 'Enter your name.'
                      : null,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.next,
                  decoration: const InputDecoration(
                    labelText: 'Student email',
                    prefixIcon: Icon(Icons.email_outlined),
                  ),
                  validator: (value) {
                    final email = value?.trim() ?? '';
                    if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$')
                        .hasMatch(email)) {
                      return 'Enter a valid email address.';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  initialValue: _selectedProject,
                  decoration: const InputDecoration(
                    labelText: 'Project to discuss',
                    prefixIcon: Icon(Icons.lightbulb_outline),
                  ),
                  items: projectOptions
                      .map(
                        (title) => DropdownMenuItem(
                          value: title,
                          child: Text(title, overflow: TextOverflow.ellipsis),
                        ),
                      )
                      .toList(growable: false),
                  onChanged: (value) {
                    if (value != null) {
                      setState(() {
                        _selectedProject = value;
                        _bookingError = null;
                      });
                    }
                  },
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: _PickerField(
                        label: 'Date',
                        icon: Icons.calendar_month_outlined,
                        value: formatDate(_selectedDate),
                        onTap: _pickDate,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _PickerField(
                        label: 'Time',
                        icon: Icons.schedule_outlined,
                        value: _selectedTime.format(context),
                        onTap: _pickTime,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                const Text(
                  'Available slots: Monday–Friday, 09:00–17:00, in 30-minute intervals. '
                  'New requests start as Pending until the staff member decides.',
                ),
                if (_bookingError != null) ...[
                  const SizedBox(height: 12),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.errorContainer,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      _bookingError!,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.onErrorContainer,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: const Text('Cancel'),
        ),
        FilledButton.icon(
          key: const Key('confirmBookingButton'),
          onPressed: _submit,
          icon: const Icon(Icons.event_available),
          label: const Text('Review request'),
        ),
      ],
    );
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(now.year, now.month, now.day),
      lastDate: now.add(const Duration(days: 60)),
      selectableDayPredicate: (date) =>
          date.weekday != DateTime.saturday &&
          date.weekday != DateTime.sunday,
    );
    if (picked == null) return;
    setState(() {
      _selectedDate = picked;
      _bookingError = null;
    });
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: _selectedTime,
      helpText: 'Choose a 30-minute meeting slot',
    );
    if (picked == null) return;
    final roundedMinute = picked.minute < 15
        ? 0
        : picked.minute < 45
            ? 30
            : 0;
    var roundedHour = picked.hour + (picked.minute >= 45 ? 1 : 0);
    if (roundedHour > 17) roundedHour = 17;
    setState(() {
      _selectedTime = TimeOfDay(hour: roundedHour, minute: roundedMinute);
      _bookingError = null;
    });
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    final controller = AppScope.of(context);
    final studentName = _nameController.text.trim();
    final studentEmail = _emailController.text.trim();
    final dateTime = _combinedDateTime;

    final validationError = controller.validateMeetingBooking(
      staffId: widget.profile.id,
      studentName: studentName,
      studentEmail: studentEmail,
      projectIdeaTitle: _selectedProject,
      dateTime: dateTime,
    );
    if (validationError != null) {
      setState(() => _bookingError = validationError);
      return;
    }

    final confirmed = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => AlertDialog(
        key: const Key('bookingConfirmationDialog'),
        title: const Text('Confirm meeting request'),
        content: SizedBox(
          width: 440,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Check the details before sending the request.'),
              const SizedBox(height: 16),
              _BookingDetailRow(label: 'Staff', value: widget.profile.name),
              _BookingDetailRow(label: 'Student', value: studentName),
              _BookingDetailRow(label: 'Email', value: studentEmail),
              _BookingDetailRow(label: 'Project', value: _selectedProject),
              _BookingDetailRow(
                label: 'Date and time',
                value: formatDateTime(dateTime),
              ),
              const SizedBox(height: 12),
              const Text('The request will start as Pending.'),
            ],
          ),
        ),
        actions: [
          TextButton(
            key: const Key('backToBookingButton'),
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Back'),
          ),
          FilledButton.icon(
            key: const Key('finalConfirmBookingButton'),
            onPressed: () => Navigator.pop(dialogContext, true),
            icon: const Icon(Icons.check),
            label: const Text('Confirm and send'),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;

    final error = controller.bookMeeting(
      staffId: widget.profile.id,
      studentName: studentName,
      studentEmail: studentEmail,
      projectIdeaTitle: _selectedProject,
      dateTime: dateTime,
    );
    if (error != null) {
      setState(() => _bookingError = error);
      return;
    }
    Navigator.pop(context, true);
  }

  DateTime _nextBookableDateTime(DateTime now) {
    var candidate = now.add(const Duration(hours: 2));
    candidate = DateTime(
      candidate.year,
      candidate.month,
      candidate.day,
      candidate.hour,
      candidate.minute < 30 ? 30 : 0,
    ).add(candidate.minute >= 30 ? const Duration(hours: 1) : Duration.zero);

    if (candidate.hour < 9) {
      candidate = DateTime(candidate.year, candidate.month, candidate.day, 9);
    }
    if (candidate.hour >= 17) {
      candidate = DateTime(
        candidate.year,
        candidate.month,
        candidate.day + 1,
        9,
      );
    }
    while (candidate.weekday == DateTime.saturday ||
        candidate.weekday == DateTime.sunday) {
      candidate = DateTime(
        candidate.year,
        candidate.month,
        candidate.day + 1,
        9,
      );
    }
    return candidate;
  }
}

class _PickerField extends StatelessWidget {
  const _PickerField({
    required this.label,
    required this.icon,
    required this.value,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final String value;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(4),
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon),
        ),
        child: Text(value),
      ),
    );
  }
}

class _BookingDetailRow extends StatelessWidget {
  const _BookingDetailRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 110,
            child: Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}
