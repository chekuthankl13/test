import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_collab_app/features/tasks/logic/string_cubit.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/validators.dart';

class CreateTaskDialog extends StatefulWidget {
  final String initialStatus;

  const CreateTaskDialog({super.key, this.initialStatus = 'To Do'});

  @override
  State<CreateTaskDialog> createState() => _CreateTaskDialogState();
}

class _CreateTaskDialogState extends State<CreateTaskDialog> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();

  DateTime? _dueDate;

  @override
  void initState() {
    super.initState();
    

    context.read<StatusCubit>().update(widget.initialStatus);
    context.read<PriorCubit>().update(AppConstants.priorityMedium);
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _dueDate ?? DateTime.now().add(const Duration(days: 1)),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (picked != null) {
      setState(() => _dueDate = picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Dialog(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 460),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text('New Task', style: theme.textTheme.headlineSmall),
                  const SizedBox(height: 24),

                  TextFormField(
                    controller: _titleController,
                    textCapitalization: TextCapitalization.sentences,
                    validator: (v) => Validators.required(v, 'Task title'),
                    decoration: const InputDecoration(
                      hintText: 'Task title',
                      prefixIcon: Icon(Icons.title_rounded, size: 20),
                    ),
                  ),
                  const SizedBox(height: 16),

                  TextFormField(
                    controller: _descriptionController,
                    maxLines: 3,
                    textCapitalization: TextCapitalization.sentences,
                    decoration: const InputDecoration(
                      hintText: 'Description (optional)',
                      prefixIcon: Padding(
                        padding: EdgeInsets.only(bottom: 48),
                        child: Icon(Icons.notes_rounded, size: 20),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                
                  Text('Status', style: theme.textTheme.titleMedium),
                  const SizedBox(height: 8),
                  BlocBuilder<StatusCubit, String>(
                    builder: (context, state) {
                      return Wrap(
                        spacing: 8,
                        children: AppConstants.taskStatuses.map((status) {
                          final isSelected = status == state;
                          final color = AppTheme.getStatusColor(status);
                          return ChoiceChip(
                            label: Text(status),
                            selected: isSelected,
                            selectedColor: color.withValues(alpha: 0.2),
                            labelStyle: TextStyle(
                              color: isSelected ? color : Colors.grey,
                             
                            ),
                            onSelected: (selected) {
                              if (selected) {
                                context.read<StatusCubit>().update(status);
                               
                              }
                            },
                          );
                        }).toList(),
                      );
                    },
                  ),
                  const SizedBox(height: 20),

                  Text('Priority', style: theme.textTheme.titleMedium),
                  const SizedBox(height: 8),
                  BlocBuilder<PriorCubit, String>(
                    builder: (context, state) {
                      return Wrap(
                        spacing: 8,
                        children: AppConstants.priorities.map((priority) {
                          final isSelected = priority == state;
                          final color = AppTheme.getPriorityColor(priority);
                          return ChoiceChip(
                            label: Text(priority),
                            selected: isSelected,
                            selectedColor: color.withValues(alpha: 0.2),
                            labelStyle: TextStyle(
                              color: isSelected ? color : Colors.grey,
                              fontWeight: isSelected
                                  ? FontWeight.w600
                                  : FontWeight.w400,
                            ),
                            onSelected: (selected) {
                              if (selected) {
                              
                                context.read<PriorCubit>().update(priority);
                              }
                            },
                          );
                        }).toList(),
                      );
                    },
                  ),
                  const SizedBox(height: 20),

          
                  InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onTap: _pickDate,
                    child: InputDecorator(
                      decoration: InputDecoration(
                        hintText: 'Due date (optional)',
                        prefixIcon: const Icon(
                          Icons.calendar_today_rounded,
                          size: 20,
                        ),
                        suffixIcon: _dueDate != null
                            ? IconButton(
                                icon: const Icon(Icons.clear, size: 18),
                                onPressed: () =>
                                    setState(() => _dueDate = null),
                              )
                            : null,
                      ),
                      child: Text(
                        _dueDate != null
                            ? '${_dueDate!.day}/${_dueDate!.month}/${_dueDate!.year}'
                            : 'Select due date',
                        style: TextStyle(
                          color: _dueDate != null
                              ? theme.colorScheme.onSurface
                              : theme.colorScheme.onSurface.withValues(
                                  alpha: 0.4,
                                ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 28),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('Cancel'),
                      ),
                      const SizedBox(width: 12),
                      ElevatedButton(
                        onPressed: () {
                          if (_formKey.currentState?.validate() ?? false) {
                            Navigator.pop(context, {
                              'title': _titleController.text.trim(),
                              'description': _descriptionController.text.trim(),
                              'status': context.read<StatusCubit>().state,
                              'priority': context.read<PriorCubit>().state,
                              'dueDate': _dueDate,
                            });
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                        ),
                        child: const Text('Create Task'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
