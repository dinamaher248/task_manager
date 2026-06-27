import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../../../core/theme/colors.dart';
import '../../../../core/theme/typography.dart';
import '../../../../core/widgets/gradient_button.dart';
import '../../../../core/widgets/sol_text_field.dart';
import '../../domain/entities/task_entity.dart';
import '../cubit/tasks_cubit.dart';

/// Bottom sheet used to add a new task to a project.
class AddTaskSheet extends StatefulWidget {
  const AddTaskSheet({super.key});

  @override
  State<AddTaskSheet> createState() => _AddTaskSheetState();
}

class _AddTaskSheetState extends State<AddTaskSheet> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  TaskPriority _priority = TaskPriority.medium;

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 22,
        right: 22,
        top: 22,
        bottom: 22 + MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.white30,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
            const SizedBox(height: 18),
            Text('NEW TASK', style: AppTypography.mono()),
            const SizedBox(height: 8),
            Text('Add a task to this project', style: AppTypography.display(size: 20)),
            const SizedBox(height: 20),
            SolTextField(
              controller: _titleController,
              label: 'Task title',
              icon: FontAwesomeIcons.listCheck,
              validator: (v) => (v == null || v.trim().isEmpty) ? 'Title is required' : null,
            ),
            const SizedBox(height: 14),
            SolTextField(
              controller: _descriptionController,
              label: 'Description',
              icon: FontAwesomeIcons.alignLeft,
              validator: (v) => (v == null || v.trim().isEmpty) ? 'Description is required' : null,
            ),
            const SizedBox(height: 18),
            Text('PRIORITY', style: AppTypography.mono(size: 10, color: AppColors.white50)),
            const SizedBox(height: 10),
            Row(
              children: TaskPriority.values.map((p) {
                final selected = p == _priority;
                return Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() => _priority = p),
                    child: Container(
                      margin: EdgeInsets.only(right: p != TaskPriority.values.last ? 10 : 0),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: selected ? AppColors.purple500.withOpacity(0.25) : Colors.white.withOpacity(0.03),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: selected ? AppColors.blueGlow : AppColors.fieldBorder),
                      ),
                      child: Text(
                        p.label,
                        style: AppTypography.body(
                          size: 13,
                          weight: FontWeight.w600,
                          color: selected ? AppColors.white : AppColors.white50,
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 24),
            BlocBuilder<TasksCubit, TasksState>(
              builder: (context, state) {
                final isSubmitting = state is TasksLoaded && state.isSubmitting;
                return GradientButton(
                  label: 'Add Task',
                  isLoading: isSubmitting,
                  onPressed: () async {
                    if (_formKey.currentState?.validate() ?? false) {
                      await context.read<TasksCubit>().addTask(
                            title: _titleController.text.trim(),
                            description: _descriptionController.text.trim(),
                            priority: _priority,
                          );
                      if (context.mounted) Navigator.of(context).pop();
                    }
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
