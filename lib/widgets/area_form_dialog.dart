import 'package:flutter/material.dart';
import 'package:up2245302/models/area_of_interest.dart';

// Interest form result.
class AreaFormResult {
  const AreaFormResult({required this.name, required this.description});

  final String name;
  final String description;
}

Future<AreaFormResult?> showAreaFormDialog(
  BuildContext context, {
  AreaOfInterest? initialArea,
}) {
  return showDialog<AreaFormResult>(
    context: context,
    builder: (context) => _AreaFormDialog(initialArea: initialArea),
  );
}

class _AreaFormDialog extends StatefulWidget {
  const _AreaFormDialog({this.initialArea});

  final AreaOfInterest? initialArea;

  @override
  State<_AreaFormDialog> createState() => _AreaFormDialogState();
}

class _AreaFormDialogState extends State<_AreaFormDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _descriptionController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.initialArea?.name ?? '');
    _descriptionController =
        TextEditingController(text: widget.initialArea?.description ?? '');
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.initialArea == null ? 'Add area of interest' : 'Edit area'),
      content: SizedBox(
        width: 520,
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: _nameController,
                autofocus: true,
                decoration: const InputDecoration(
                  labelText: 'Area name',
                  hintText: 'For example, Software Maintenance',
                ),
                validator: (value) => value == null || value.trim().isEmpty
                    ? 'Enter an area name.'
                    : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _descriptionController,
                minLines: 3,
                maxLines: 5,
                decoration: const InputDecoration(
                  labelText: 'Description',
                  hintText: 'Explain the topics covered by this area.',
                  alignLabelWithHint: true,
                ),
                validator: (value) => value == null || value.trim().length < 10
                    ? 'Enter a description of at least 10 characters.'
                    : null,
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
          onPressed: () {
            if (!_formKey.currentState!.validate()) return;
            Navigator.pop(
              context,
              AreaFormResult(
                name: _nameController.text.trim(),
                description: _descriptionController.text.trim(),
              ),
            );
          },
          child: Text(widget.initialArea == null ? 'Add' : 'Save'),
        ),
      ],
    );
  }
}
