import 'package:flutter/material.dart';

import '../../../../core/constants/app_constants.dart';
import '../../domain/entities/village_issue.dart';
import '../controllers/issues_controller.dart';

/// Validated form sheet for submitting a new village civic issue.
class ReportIssueSheet extends StatefulWidget {
  const ReportIssueSheet({
    super.key,
    required this.controller,
  });

  final IssuesController controller;

  @override
  State<ReportIssueSheet> createState() => _ReportIssueSheetState();
}

class _ReportIssueSheetState extends State<ReportIssueSheet> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _reporterController = TextEditingController();
  IssueCategory _category = IssueCategory.roads;
  String _ward = 'Ward 1';
  String? _submitError;

  static const List<String> _wards = [
    'Ward 1',
    'Ward 2',
    'Ward 3',
    'Ward 4',
    'Ward 5',
    'Ward 6',
  ];

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _reporterController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _submitError = null);

    final error = await widget.controller.reportIssue(
      title: _titleController.text,
      description: _descriptionController.text,
      category: _category,
      ward: _ward,
      reporterName: _reporterController.text,
    );

    if (!mounted) return;
    if (error != null) {
      setState(() => _submitError = error);
      return;
    }

    Navigator.of(context).pop(true);
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.viewInsetsOf(context).bottom;
    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppConstants.spaceLg,
        AppConstants.spaceMd,
        AppConstants.spaceLg,
        AppConstants.spaceLg + bottomInset,
      ),
      child: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Report a Civic Issue',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 4),
              Text(
                'Share location and details so the Panchayat team can respond.',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
              ),
              const SizedBox(height: AppConstants.spaceMd),
              TextFormField(
                controller: _titleController,
                textInputAction: TextInputAction.next,
                decoration: const InputDecoration(
                  labelText: 'Issue Title',
                  hintText: 'e.g., Broken water tap near school',
                ),
                validator: (value) {
                  if (value == null || value.trim().length < 5) {
                    return 'Enter at least 5 characters.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: AppConstants.spaceMd),
              Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<IssueCategory>(
                      value: _category,
                      decoration: const InputDecoration(labelText: 'Category'),
                      items: [
                        for (final cat in IssueCategory.values)
                          DropdownMenuItem(value: cat, child: Text(cat.label)),
                      ],
                      onChanged: (value) {
                        if (value != null) setState(() => _category = value);
                      },
                    ),
                  ),
                  const SizedBox(width: AppConstants.spaceMd),
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      value: _ward,
                      decoration: const InputDecoration(labelText: 'Ward'),
                      items: [
                        for (final ward in _wards)
                          DropdownMenuItem(value: ward, child: Text(ward)),
                      ],
                      onChanged: (value) {
                        if (value != null) setState(() => _ward = value);
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppConstants.spaceMd),
              TextFormField(
                controller: _descriptionController,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Description',
                  hintText: 'Describe where the issue is and how it affects residents',
                ),
                validator: (value) {
                  if (value == null || value.trim().length < 12) {
                    return 'Enter at least 12 characters.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: AppConstants.spaceMd),
              TextFormField(
                controller: _reporterController,
                decoration: const InputDecoration(
                  labelText: 'Your Name',
                  hintText: 'e.g., Suresh K.',
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter your name.';
                  }
                  return null;
                },
              ),
              if (_submitError != null) ...[
                const SizedBox(height: AppConstants.spaceSm),
                Text(
                  _submitError!,
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
              ],
              const SizedBox(height: AppConstants.spaceLg),
              SizedBox(
                width: double.infinity,
                child: ListenableBuilder(
                  listenable: widget.controller,
                  builder: (context, _) => FilledButton.icon(
                    onPressed: widget.controller.isSubmitting ? null : _submit,
                    icon: const Icon(Icons.send_rounded),
                    label: Text(
                      widget.controller.isSubmitting
                          ? 'Submitting...'
                          : 'Submit Report',
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
