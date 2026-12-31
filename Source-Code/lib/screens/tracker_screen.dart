import 'package:material_ui/material_ui.dart';

import '../models/meeting.dart';
import '../services/storage.dart';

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
          final item = meeting.actionItems[i];
          if (!item.isDone) {
            tasks.add(
              _TrackerTask(
                meeting: meeting,
                meetingIndex: m,
                itemIndex: i,
                item: item,
              ),
            );
          }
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

  Future<void> _markDone(_TrackerTask task) async {
    try {
      final meetings = _meetings;
      final meeting = meetings[task.meetingIndex];
      meeting.actionItems[task.itemIndex].isDone = true;
      await _storage.saveMeetings(meetings);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Completed "${task.item.title}".')),
      );
      await _loadTasks();
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not update task.')),
      );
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

    if (_tasks.isEmpty) {
      return RefreshIndicator(
        onRefresh: _loadTasks,
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          children: [
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.6,
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.task_alt, size: 56, color: scheme.primary),
                    const SizedBox(height: 12),
                    Text(
                      'No pending tasks',
                      style: theme.textTheme.titleLarge,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'All action items are completed.',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      );
    }

    final overdueCount = _tasks.where((t) => _isOverdue(t.item)).length;

    return RefreshIndicator(
      onRefresh: _loadTasks,
      child: ListView.separated(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
        itemCount: _tasks.length + 1,
        separatorBuilder: (_, __) => const SizedBox(height: 10),
        itemBuilder: (context, index) {
          if (index == 0) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Row(
                children: [
                  Text(
                    '${_tasks.length} pending',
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
            );
          }

          final task = _tasks[index - 1];
          final item = task.item;
          final overdue = _isOverdue(item);
          return Card(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(4, 6, 12, 10),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Checkbox(
                    value: false,
                    onChanged: (value) {
                      if (value == true) _markDone(task);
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
                          style: theme.textTheme.titleMedium,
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
                                style: theme.textTheme.bodySmall?.copyWith(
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
                                style: theme.textTheme.bodySmall?.copyWith(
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
          );
        },
      ),
    );
  }
}
