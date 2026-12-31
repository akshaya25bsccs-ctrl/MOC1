import 'package:material_ui/material_ui.dart';

import '../models/meeting.dart';
import '../services/storage.dart';

enum _TrackerFilter { all, pending, done, overdue }

class _TrackerTask {
  final Meeting meeting;
  final int meetingIndex;
  final int itemIndex;
  final ActionItem item;

  _TrackerTask({
    required this.meeting,
    required this.meetingIndex,
    required this.itemIndex,
    required this.item,
  });
}

class TrackerScreen extends StatefulWidget {
  const TrackerScreen({super.key});

  @override
  State<TrackerScreen> createState() => _TrackerScreenState();
}

class _TrackerScreenState extends State<TrackerScreen> {
  final MeetingStorage _storage = MeetingStorage();
  List<Meeting> _meetings = [];
  List<_TrackerTask> _tasks = [];
  bool _loading = true;
  String? _error;
  _TrackerFilter _filter = _TrackerFilter.all;

  @override
  void initState() {
    super.initState();
    _loadTasks();
  }

  DateTime? _parseDate(String value) {
    final parsed = DateTime.tryParse(value.trim());
    if (parsed == null) return null;
    return DateTime(parsed.year, parsed.month, parsed.day);
  }

  bool _isOverdue(ActionItem item) {
    if (item.isDone) return false;
    final due = _parseDate(item.deadline);
    if (due == null) return false;
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    return due.isBefore(today);
  }

  Future<void> _loadTasks() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final meetings = await _storage.loadMeetings();
      final tasks = <_TrackerTask>[];
      for (var m = 0; m < meetings.length; m++) {
        final meeting = meetings[m];
        for (var i = 0; i < meeting.actionItems.length; i++) {
          tasks.add(
            _TrackerTask(
              meeting: meeting,
              meetingIndex: m,
              itemIndex: i,
              item: meeting.actionItems[i],
            ),
          );
        }
      }
      tasks.sort((a, b) {
        final aOverdue = _isOverdue(a.item);
        final bOverdue = _isOverdue(b.item);
        if (aOverdue != bOverdue) return aOverdue ? -1 : 1;

        final aDate = _parseDate(a.item.deadline);
        final bDate = _parseDate(b.item.deadline);
        if (aDate != null && bDate != null && aDate != bDate) {
          return aDate.compareTo(bDate);
        }
        if (aDate != null && bDate == null) return -1;
        if (aDate == null && bDate != null) return 1;
        return a.item.title.compareTo(b.item.title);
      });
      if (!mounted) return;
      setState(() {
        _meetings = meetings;
        _tasks = tasks;
        _loading = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _error = 'Could not load tasks.';
        _loading = false;
      });
    }
  }

  Future<void> _toggleTask(_TrackerTask task, bool value) async {
    try {
      final meetings = _meetings;
      final meeting = meetings[task.meetingIndex];
      meeting.actionItems[task.itemIndex].isDone = value;
      await _storage.saveMeetings(meetings);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            value
                ? 'Completed "${task.item.title}".'
                : 'Reopened "${task.item.title}".',
          ),
        ),
      );
      await _loadTasks();
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not update task.')),
      );
    }
  }

  List<_TrackerTask> get _filteredTasks {
    switch (_filter) {
      case _TrackerFilter.pending:
        return _tasks.where((t) => !t.item.isDone).toList();
      case _TrackerFilter.done:
        return _tasks.where((t) => t.item.isDone).toList();
      case _TrackerFilter.overdue:
        return _tasks
            .where((t) => !t.item.isDone && _isOverdue(t.item))
            .toList();
      case _TrackerFilter.all:
        return _tasks;
    }
  }

  String _filterLabel(_TrackerFilter filter) {
    switch (filter) {
      case _TrackerFilter.all:
        return 'All';
      case _TrackerFilter.pending:
        return 'Pending';
      case _TrackerFilter.done:
        return 'Done';
      case _TrackerFilter.overdue:
        return 'Overdue';
    }
  }

  String _emptyMessage() {
    switch (_filter) {
      case _TrackerFilter.pending:
        return 'All action items are completed.';
      case _TrackerFilter.done:
        return 'No completed tasks yet.';
      case _TrackerFilter.overdue:
        return 'No overdue tasks.';
      case _TrackerFilter.all:
        return 'Add action items from a meeting to see them here.';
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    if (_loading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_error != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.error_outline, size: 48, color: scheme.error),
              const SizedBox(height: 12),
              Text(_error!, style: theme.textTheme.titleMedium),
              const SizedBox(height: 12),
              FilledButton.icon(
                onPressed: _loadTasks,
                icon: const Icon(Icons.refresh),
                label: const Text('Retry'),
              ),
            ],
          ),
        ),
      );
    }

    final pendingCount = _tasks.where((t) => !t.item.isDone).length;
    final overdueCount =
        _tasks.where((t) => !t.item.isDone && _isOverdue(t.item)).length;
    final filtered = _filteredTasks;

    return RefreshIndicator(
      onRefresh: _loadTasks,
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
        children: [
          Row(
            children: [
              Text(
                '$pendingCount pending',
                style: theme.textTheme.titleMedium,
              ),
              const Spacer(),
              if (overdueCount > 0)
                Text(
                  '$overdueCount overdue',
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: scheme.error,
                    fontWeight: FontWeight.bold,
                  ),
                ),
            ],
          ),
          const SizedBox(height: 12),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: _TrackerFilter.values.map((filter) {
                final selected = _filter == filter;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(_filterLabel(filter)),
                    selected: selected,
                    onSelected: (_) {
                      setState(() => _filter = filter);
                    },
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 12),
          if (filtered.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 40),
              child: Container(
                width: double.infinity,
                padding:
                    const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
                decoration: BoxDecoration(
                  color: scheme.surfaceContainerLow,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: scheme.outlineVariant),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CircleAvatar(
                      radius: 34,
                      backgroundColor: scheme.primaryContainer,
                      child: Icon(
                        Icons.task_alt,
                        size: 34,
                        color: scheme.onPrimaryContainer,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'No tasks',
                      style: theme.textTheme.titleLarge,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      _emptyMessage(),
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            )
          else
            ...filtered.map((task) {
              final item = task.item;
              final overdue = _isOverdue(item);
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(4, 6, 12, 10),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Checkbox(
                          value: item.isDone,
                          onChanged: (value) {
                            _toggleTask(task, value ?? false);
                          },
                        ),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(height: 10),
                              Text(
                                item.title,
                                style: theme.textTheme.titleMedium?.copyWith(
                                  decoration: item.isDone
                                      ? TextDecoration.lineThrough
                                      : TextDecoration.none,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Row(
                                children: [
                                  Icon(
                                    Icons.event_note,
                                    size: 15,
                                    color: scheme.onSurfaceVariant,
                                  ),
                                  const SizedBox(width: 5),
                                  Expanded(
                                    child: Text(
                                      task.meeting.title,
                                      style:
                                          theme.textTheme.bodySmall?.copyWith(
                                        color: scheme.onSurfaceVariant,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 4),
                              Row(
                                children: [
                                  Icon(
                                    Icons.person,
                                    size: 15,
                                    color: scheme.onSurfaceVariant,
                                  ),
                                  const SizedBox(width: 5),
                                  Expanded(
                                    child: Text(
                                      item.assignee.isEmpty
                                          ? 'Unassigned'
                                          : item.assignee,
                                      style: theme.textTheme.bodySmall,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 4),
                              Row(
                                children: [
                                  Icon(
                                    overdue
                                        ? Icons.warning_amber_rounded
                                        : Icons.calendar_today,
                                    size: 15,
                                    color: overdue
                                        ? scheme.error
                                        : scheme.onSurfaceVariant,
                                  ),
                                  const SizedBox(width: 5),
                                  Expanded(
                                    child: Text(
                                      item.deadline.isEmpty
                                          ? 'No deadline'
                                          : overdue
                                              ? 'Due ${item.deadline} (Overdue)'
                                              : 'Due ${item.deadline}',
                                      style:
                                          theme.textTheme.bodySmall?.copyWith(
                                        color: overdue ? scheme.error : null,
                                        fontWeight:
                                            overdue ? FontWeight.bold : null,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }),
        ],
      ),
    );
  }
}
