import 'package:material_ui/material_ui.dart';

import '../models/meeting.dart';
import '../services/storage.dart';

class MeetingDetailScreen extends StatefulWidget {
  const MeetingDetailScreen({super.key, required this.meeting});

  final Meeting meeting;

  @override
  State<MeetingDetailScreen> createState() => _MeetingDetailScreenState();
}

class _MeetingDetailScreenState extends State<MeetingDetailScreen> {
  final MeetingStorage _storage = MeetingStorage();
  late Meeting _meeting;

  @override
  void initState() {
    super.initState();
    _meeting = widget.meeting;
  }

  Future<void> _toggleAction(int index, bool value) async {
    setState(() {
      _meeting.actionItems[index].isDone = value;
    });
    try {
      final meetings = await _storage.loadMeetings();
      final idx = meetings.indexWhere((m) => m.id == _meeting.id);
      if (idx != -1) {
        meetings[idx] = _meeting;
        await _storage.saveMeetings(meetings);
      }
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not save action item change.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final pending = _meeting.actionItems.where((item) => !item.isDone).length;

    return Scaffold(
      appBar: AppBar(title: const Text('Meeting Details')),
      body: ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
          children: [
            Text(_meeting.title, style: theme.textTheme.headlineSmall),
            const SizedBox(height: 16),
            _infoTile(
              context,
              icon: Icons.calendar_today,
              label: 'Date',
              value: _meeting.date.isEmpty ? 'Not set' : _meeting.date,
            ),
            const SizedBox(height: 12),
            _infoTile(
              context,
              icon: Icons.people,
              label: 'Participants',
              value: _meeting.attendees.isEmpty
                  ? 'No participants added'
                  : _meeting.attendees,
            ),
            const SizedBox(height: 20),
            _sectionTitle(theme, 'Notes'),
            const SizedBox(height: 8),
            Text(
              _meeting.notes.isEmpty ? 'No notes recorded.' : _meeting.notes,
              style: theme.textTheme.bodyLarge,
            ),
            const SizedBox(height: 20),
            _sectionTitle(theme, 'Decision'),
            const SizedBox(height: 8),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: scheme.secondaryContainer,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                _meeting.decision.isEmpty
                    ? 'No decision recorded.'
                    : _meeting.decision,
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: scheme.onSecondaryContainer,
                ),
              ),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(child: _sectionTitle(theme, 'Action Items')),
                Text(
                  '${_meeting.actionItems.length} total Â· $pending pending',
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            if (_meeting.actionItems.isEmpty)
              Text(
                'No action items for this meeting.',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              )
            else
              ...List.generate(_meeting.actionItems.length, (index) {
                final item = _meeting.actionItems[index];
                final subtitleParts = <String>[];
                if (item.assignee.isNotEmpty) {
                  subtitleParts.add('Assignee: ${item.assignee}');
                }
                if (item.deadline.isNotEmpty) {
                  subtitleParts.add('Due: ${item.deadline}');
                }
                return Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  child: CheckboxListTile(
                    value: item.isDone,
                    onChanged: (value) => _toggleAction(index, value ?? false),
                    title: Text(
                      item.title,
                      style: theme.textTheme.titleSmall?.copyWith(
                        decoration: item.isDone
                            ? TextDecoration.lineThrough
                            : TextDecoration.none,
                      ),
                    ),
                    subtitle: subtitleParts.isEmpty
                        ? null
                        : Text(subtitleParts.join(' Â· ')),
                    controlAffinity: ListTileControlAffinity.leading,
                  ),
                );
              }),
          ],
      ),
    );
  }

  Widget _sectionTitle(ThemeData theme, String text) {
    return Text(
      text,
      style: theme.textTheme.titleMedium?.copyWith(
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _infoTile(
    BuildContext context, {
    required IconData icon,
    required String label,
    required String value,
  }) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 20, color: scheme.primary),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: theme.textTheme.labelMedium?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 2),
              Text(value, style: theme.textTheme.bodyLarge),
            ],
          ),
        ),
      ],
    );
  }
}

