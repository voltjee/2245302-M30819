import 'package:flutter/material.dart';
import 'package:up2245302/models/project_idea.dart';

// Project form result.
class ProjectIdeaFormResult {
  const ProjectIdeaFormResult({
    required this.title,
    required this.summary,
    required this.difficulty,
    required this.technologies,
    required this.isAvailable,
  });

  final String title;
  final String summary;
  final String difficulty;
  final List<String> technologies;
  final bool isAvailable;
}

Future<ProjectIdeaFormResult?> showProjectIdeaFormDialog(
  BuildContext context, {
  ProjectIdea? initialIdea,
}) {
  return showDialog<ProjectIdeaFormResult>(
    context: context,
    builder: (context) => _ProjectIdeaFormDialog(initialIdea: initialIdea),
  );
}

class _ProjectIdeaFormDialog extends StatefulWidget {
  const _ProjectIdeaFormDialog({this.initialIdea});

  final ProjectIdea? initialIdea;

  @override
  State<_ProjectIdeaFormDialog> createState() =>
      _ProjectIdeaFormDialogState();
}

class _ProjectIdeaFormDialogState extends State<_ProjectIdeaFormDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleController;
  late final TextEditingController _summaryController;
  late final TextEditingController _technologiesController;
  late String _difficulty;
  late bool _isAvailable;

  static const difficulties = ['Beginner', 'Intermediate', 'Advanced'];

  @override
  void initState() {
    super.initState();
    final idea = widget.initialIdea;
    _titleController = TextEditingController(text: idea?.title ?? '');
    _summaryController = TextEditingController(text: idea?.summary ?? '');
    _technologiesController =
        TextEditingController(text: idea?.technologies.join(', ') ?? '');
    _difficulty = idea?.difficulty ?? 'Intermediate';
    _isAvailable = idea?.isAvailable ?? true;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _summaryController.dispose();
    _technologiesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.initialIdea == null ? 'Add project idea' : 'Edit project idea'),
      content: SizedBox(
        width: 560,
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  controller: _titleController,
                  autofocus: true,
                  decoration: const InputDecoration(labelText: 'Project title'),
                  validator: (value) => value == null || value.trim().isEmpty
                      ? 'Enter a project title.'
                      : null,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _summaryController,
                  minLines: 4,
                  maxLines: 6,
                  decoration: const InputDecoration(
                    labelText: 'Project summary',
                    alignLabelWithHint: true,
                  ),
                  validator: (value) => value == null || value.trim().length < 20
                      ? 'Enter a summary of at least 20 characters.'
                      : null,
                ),
                const SizedBox(height: 16),
                DropdownButtonFormField<String>(
                  initialValue: _difficulty,
                  decoration: const InputDecoration(labelText: 'Difficulty'),
                  items: difficulties
                      .map((value) => DropdownMenuItem(
                            value: value,
                            child: Text(value),
                          ))
                      .toList(),
                  onChanged: (value) => setState(() => _difficulty = value!),
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _technologiesController,
                  decoration: const InputDecoration(
                    labelText: 'Technologies',
                    hintText: 'Flutter, REST API, Firebase',
                    helperText: 'Separate technologies with commas.',
                  ),
                  validator: (value) {
                    final technologies = (value ?? '')
                        .split(',')
                        .map((item) => item.trim())
                        .where((item) => item.isNotEmpty);
                    return technologies.isEmpty
                        ? 'Enter at least one technology.'
                        : null;
                  },
                ),
                const SizedBox(height: 8),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Available to students'),
                  subtitle: const Text(
                    'Unavailable ideas remain visible but are clearly marked.',
                  ),
                  value: _isAvailable,
                  onChanged: (value) => setState(() => _isAvailable = value),
                ),
              ],
            ),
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
            final technologies = _technologiesController.text
                .split(',')
                .map((value) => value.trim())
                .where((value) => value.isNotEmpty)
                .toSet()
                .toList();
            Navigator.pop(
              context,
              ProjectIdeaFormResult(
                title: _titleController.text.trim(),
                summary: _summaryController.text.trim(),
                difficulty: _difficulty,
                technologies: technologies,
                isAvailable: _isAvailable,
              ),
            );
          },
          child: Text(widget.initialIdea == null ? 'Add' : 'Save'),
        ),
      ],
    );
  }
}
