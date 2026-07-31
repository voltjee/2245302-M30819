import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:up2245302/models/staff_profile.dart';

class CapacitySettingsResult {
  const CapacitySettingsResult({
    required this.supervisionCapacity,
    required this.currentSupervisees,
  });

  final int supervisionCapacity;
  final int currentSupervisees;
}

Future<CapacitySettingsResult?> showCapacitySettingsDialog(
  BuildContext context, {
  required StaffProfile profile,
}) {
  return showDialog<CapacitySettingsResult>(
    context: context,
    builder: (context) => _CapacitySettingsDialog(profile: profile),
  );
}

class _CapacitySettingsDialog extends StatefulWidget {
  const _CapacitySettingsDialog({required this.profile});

  final StaffProfile profile;

  @override
  State<_CapacitySettingsDialog> createState() =>
      _CapacitySettingsDialogState();
}

class _CapacitySettingsDialogState extends State<_CapacitySettingsDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _capacityController;
  late final TextEditingController _currentController;

  @override
  void initState() {
    super.initState();
    _capacityController = TextEditingController(
      text: widget.profile.supervisionCapacity.toString(),
    );
    _currentController = TextEditingController(
      text: widget.profile.currentSupervisees.toString(),
    );
  }

  @override
  void dispose() {
    _capacityController.dispose();
    _currentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Capacity settings'),
      content: SizedBox(
        width: 480,
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: _capacityController,
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                decoration: const InputDecoration(
                  labelText: 'Maximum supervised students',
                  prefixIcon: Icon(Icons.groups_outlined),
                  helperText:
                      'This number is also the weekly meeting capacity. Allowed range: 1–20.',
                ),
                validator: (value) => _validateRange(value, 1, 20),
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _currentController,
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                decoration: const InputDecoration(
                  labelText: 'Currently supervised students',
                  prefixIcon: Icon(Icons.person_pin_outlined),
                ),
                validator: (value) {
                  final parsed = int.tryParse(value ?? '');
                  final capacity = int.tryParse(_capacityController.text);
                  if (parsed == null || parsed < 0) {
                    return 'Enter zero or a positive number.';
                  }
                  if (capacity != null && parsed > capacity) {
                    return 'Cannot be greater than the maximum capacity.';
                  }
                  return null;
                },
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: _submit,
          child: const Text('Save capacity'),
        ),
      ],
    );
  }

  String? _validateRange(String? value, int minimum, int maximum) {
    final parsed = int.tryParse(value ?? '');
    if (parsed == null || parsed < minimum || parsed > maximum) {
      return 'Enter a number from $minimum to $maximum.';
    }
    return null;
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    Navigator.pop(
      context,
      CapacitySettingsResult(
        supervisionCapacity: int.parse(_capacityController.text),
        currentSupervisees: int.parse(_currentController.text),
      ),
    );
  }
}
