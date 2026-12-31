import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../models/meeting.dart';
import '../services/storage.dart';
import '../services/summary.dart';

class SummaryScreen extends StatefulWidget {
  const SummaryScreen({super.key});

  @override
  State<SummaryScreen> createState() => _SummaryScreenState();
}

class _SummaryScreenState extends State<SummaryScreen> {
  final MeetingStorage _storage = MeetingStorage();
  List<Meeting> _meetings = [];
  Meeting? _selected;
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadMeetings();
  }

  Future<void> _loadMeetings() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final meetings = await _storage.loadMeetings();
      if (!mounted) return;
      setState(() {
        _meetings = meetings;
        if (meetings.isEmpty) {
          _selected = null;
        } else if (_selected == null) {
          _selected = meetings.first;
        } else {
          final match = meetings.where((m) => m.id == _selected!.id);
          _selected = match.isEmpty ? meetings.first : match.first;
        }
        _loading = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _error = 'Could not load meetings.';
        _loading = false;
      });
    }
  }

  Future<void> _copySummary() async {
    final meeting = _selected;
    if (meeting == null) return;
    final text = SummaryService.build(meeting);
    await Clipboard.setData(ClipboardData(text: text));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Summary copied to clipboard.')),
    );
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
                onPressed: _loadMeetings,
                icon: const Icon(Icons.refresh),
                label: const Text('Retry'),
              ),
            ],
          ),
        ),
      );
    }

    if (_meetings.isEmpty || _selected == null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.summarize, size: 56, color: scheme.primary),
              const SizedBox(height: 12),
              Text('No meetings to summarize', style: theme.textTheme.titleLarge),
              const SizedBox(height: 6),
              Text(
                'Create a meeting first, then its summary will appear here.',
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      );
    }

    final summaryText = SummaryService.build(_selected!);

    return RefreshIndicator(
      onRefresh: _loadMeetings,
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
        children: [
          DropdownButtonFormField<String>(
            initialValue: _selected!.id,
            decoration: const InputDecoration(
              labelText: 'Select Meeting',
              prefixIcon: Icon(Icons.event_note),
            ),
            items: _meetings
                .map(
                  (meeting) => DropdownMenuItem<String>(
                    value: meeting.id,
                    child: Text(
                      meeting.title.isEmpty ? 'Untitled meeting' : meeting.title,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                )
                .toList(),
            onChanged: (id) {
              if (id == null) return;
              setState(() {
                _selected = _meetings.firstWhere((m) => m.id == id);
              });
            },
          ),
          const SizedBox(height: 16),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: scheme.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: scheme.outlineVariant),
            ),
            child: SelectableText(
              summaryText,
              style: theme.textTheme.bodyMedium?.copyWith(height: 1.5),
            ),
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: _copySummary,
            icon: const Icon(Icons.copy),
            label: const Text('Copy Summary'),
          ),
        ],
      ),
    );
  }
}
