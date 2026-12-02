import 'package:material_ui/material_ui.dart';

import '../models/planner_task.dart';
import '../widgets/priority_badge.dart';

class TaskSummaryScreen extends StatefulWidget {
  const TaskSummaryScreen({super.key, required this.task});

  final PlannerTask task;

  @override
  State<TaskSummaryScreen> createState() => _TaskSummaryScreenState();
}

class _TaskSummaryScreenState extends State<TaskSummaryScreen> {
  bool _isCompleted = false;

  Future<void> _markAsCompleted() async {
    if (_isCompleted) return;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        icon: const Icon(Icons.task_alt_rounded, size: 38),
        title: const Text('Complete this task?'),
        content: const Text(
          'This will mark your task as completed. Great work!',
          textAlign: TextAlign.center,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Not yet'),
          ),
          FilledButton(
            key: const Key('confirm-complete-button'),
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Yes, complete'),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;

    setState(() => _isCompleted = true);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Task marked as completed!'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text(
          'Task Summary',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
        backgroundColor: Colors.transparent,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AnimatedContainer(
                key: const Key('status-card'),
                duration: const Duration(milliseconds: 300),
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  color: _isCompleted
                      ? const Color(0xFFEAF9F1)
                      : scheme.primaryContainer,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 54,
                      height: 54,
                      decoration: BoxDecoration(
                        color: _isCompleted
                            ? const Color(0xFF20A779)
                            : scheme.primary,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        _isCompleted
                            ? Icons.check_rounded
                            : Icons.schedule_rounded,
                        color: Colors.white,
                        size: 30,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _isCompleted ? 'Completed' : 'Ready to begin',
                            key: const Key('task-status-text'),
                            style: TextStyle(
                              color: _isCompleted
                                  ? const Color(0xFF137354)
                                  : scheme.onPrimaryContainer,
                              fontSize: 20,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            _isCompleted
                                ? 'You finished this task. Well done!'
                                : 'Your plan is saved and waiting for you.',
                            style: TextStyle(
                              color: _isCompleted
                                  ? const Color(0xFF397A64)
                                  : scheme.onPrimaryContainer,
                              height: 1.4,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Container(
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: const Color(0xFFE9E6F2)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            widget.task.title,
                            key: const Key('summary-title'),
                            style: TextStyle(
                              fontSize: 25,
                              height: 1.2,
                              fontWeight: FontWeight.w900,
                              decoration: _isCompleted
                                  ? TextDecoration.lineThrough
                                  : null,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Icon(
                          Icons.bookmark_rounded,
                          color: PriorityBadge.colorFor(widget.task.priority),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    PriorityBadge(priority: widget.task.priority),
                    const SizedBox(height: 24),
                    const Divider(height: 1),
                    const SizedBox(height: 20),
                    const Text(
                      'DESCRIPTION',
                      style: TextStyle(
                        color: Color(0xFF8B8798),
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.2,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      widget.task.description.isEmpty
                          ? 'No description added.'
                          : widget.task.description,
                      key: const Key('summary-description'),
                      style: TextStyle(
                        color: widget.task.description.isEmpty
                            ? const Color(0xFF8B8798)
                            : scheme.onSurface,
                        fontSize: 16,
                        height: 1.55,
                        fontStyle: widget.task.description.isEmpty
                            ? FontStyle.italic
                            : FontStyle.normal,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),
              FilledButton.icon(
                key: const Key('complete-task-button'),
                onPressed: _isCompleted ? null : _markAsCompleted,
                icon: Icon(
                  _isCompleted
                      ? Icons.check_circle_rounded
                      : Icons.task_alt_rounded,
                ),
                label: Text(
                  _isCompleted ? 'Task Completed' : 'Mark as Completed',
                ),
              ),
              const SizedBox(height: 12),
              OutlinedButton.icon(
                key: const Key('back-to-edit-button'),
                onPressed: () => Navigator.pop(context),
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size.fromHeight(56),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  side: BorderSide(color: scheme.primary),
                ),
                icon: const Icon(Icons.edit_outlined),
                label: const Text(
                  'Back to Edit',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
