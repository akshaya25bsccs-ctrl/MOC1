import 'package:material_ui/material_ui.dart';

import '../models/meeting.dart';
import '../services/storage.dart';
import 'create_meeting_screen.dart';
import 'meeting_detail_screen.dart';
import 'summary_screen.dart';
import 'tracker_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final MeetingStorage _storage = MeetingStorage();
  List<Meeting> _meetings = [];
  bool _loading = true;
  String? _error;
  int _selectedIndex = 0;
  final TextEditingController _searchController = TextEditingController();
  String _query = '';

  @override
  void initState() {
    super.initState();
    _loadMeetings();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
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
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = 'Could not load meetings.';
        _loading = false;
      });
    }
  }

  int _pendingCount(Meeting meeting) {
    return meeting.actionItems.where((item) => !item.isDone).length;
  }

  Future<void> _onNewMeeting() async {
    final created = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) => const CreateMeetingScreen(),
      ),
    );
    if (created == true) {
      await _loadMeetings();
    }
  }

  Future<void> _openMeeting(Meeting meeting) async {
    await Navigator.of(context).push<void>(
      MaterialPageRoute(
        builder: (_) => MeetingDetailScreen(meeting: meeting),
      ),
    );
    await _loadMeetings();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          _selectedIndex == 0
              ? 'MeetingMemo'
              : _selectedIndex == 1
                  ? 'Tracker'
                  : 'Summary',
        ),
        actions: [
          if (_selectedIndex == 0)
            IconButton(
              tooltip: 'Refresh',
              onPressed: _loading ? null : _loadMeetings,
              icon: const Icon(Icons.refresh),
            ),
        ],
      ),
      body: _buildTabBody(theme, scheme),
      floatingActionButton: _selectedIndex == 0
          ? FloatingActionButton.extended(
              onPressed: _onNewMeeting,
              icon: const Icon(Icons.add),
              label: const Text('New Meeting'),
            )
          : null,
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() => _selectedIndex = index);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.event_note_outlined),
            selectedIcon: Icon(Icons.event_note),
            label: 'Meeting',
          ),
          NavigationDestination(
            icon: Icon(Icons.checklist_outlined),
            selectedIcon: Icon(Icons.checklist),
            label: 'Tracker',
          ),
          NavigationDestination(
            icon: Icon(Icons.summarize_outlined),
            selectedIcon: Icon(Icons.summarize),
            label: 'Summary',
          ),
        ],
      ),
    );
  }

  Widget _buildTabBody(ThemeData theme, ColorScheme scheme) {
    switch (_selectedIndex) {
      case 1:
        return const TrackerScreen();
      case 2:
        return const SummaryScreen();
      default:
        return _buildBody(theme, scheme);
    }
  }

  Widget _placeholder(
    ThemeData theme,
    ColorScheme scheme, {
    required IconData icon,
    required String title,
    required String message,
  }) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 56, color: scheme.primary),
            const SizedBox(height: 12),
            Text(title, style: theme.textTheme.titleLarge),
            const SizedBox(height: 6),
            Text(
              message,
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

  Widget _statCard(
    ThemeData theme,
    ColorScheme scheme, {
    required IconData icon,
    required String label,
    required int value,
    required Color color,
    required Color onColor,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Icon(icon, color: onColor, size: 24),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  '$value',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.titleLarge?.copyWith(
                    color: onColor,
                    fontWeight: FontWeight.bold,
                    height: 1.1,
                  ),
                ),
                Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.labelMedium?.copyWith(color: onColor),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBody(ThemeData theme, ColorScheme scheme) {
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

    if (_meetings.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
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
                    Icons.event_note,
                    size: 34,
                    color: scheme.onPrimaryContainer,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'No meetings yet',
                  style: theme.textTheme.titleLarge,
                ),
                const SizedBox(height: 8),
                Text(
                  'Tap New Meeting to create your first one.',
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    final query = _query.trim().toLowerCase();
    final filtered = query.isEmpty
        ? _meetings
        : _meetings.where((meeting) {
            return meeting.title.toLowerCase().contains(query) ||
                meeting.attendees.toLowerCase().contains(query) ||
                meeting.notes.toLowerCase().contains(query);
          }).toList();

    var pendingTotal = 0;
    var overdueTotal = 0;
    var completeTotal = 0;
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    for (final meeting in _meetings) {
      for (final item in meeting.actionItems) {
        if (item.isDone) {
          completeTotal++;
          continue;
        }
        pendingTotal++;
        final due = DateTime.tryParse(item.deadline.trim());
        if (due != null) {
          final dueDay = DateTime(due.year, due.month, due.day);
          if (dueDay.isBefore(today)) overdueTotal++;
        }
      }
    }

    return Column(
      children: [
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
          crossAxisCount: 2,
          childAspectRatio: 2.2,
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
          children: [
            _statCard(
              theme,
              scheme,
              icon: Icons.event_note,
              label: 'Meetings',
              value: _meetings.length,
              color: scheme.primaryContainer,
              onColor: scheme.onPrimaryContainer,
            ),
            _statCard(
              theme,
              scheme,
              icon: Icons.pending_actions,
              label: 'Pending',
              value: pendingTotal,
              color: scheme.tertiaryContainer,
              onColor: scheme.onTertiaryContainer,
            ),
            _statCard(
              theme,
              scheme,
              icon: Icons.warning_amber_rounded,
              label: 'Overdue',
              value: overdueTotal,
              color: scheme.errorContainer,
              onColor: scheme.onErrorContainer,
            ),
            _statCard(
              theme,
              scheme,
              icon: Icons.task_alt,
              label: 'Complete',
              value: completeTotal,
              color: scheme.secondaryContainer,
              onColor: scheme.onSecondaryContainer,
            ),
          ],
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
          child: TextField(
            controller: _searchController,
            onChanged: (value) => setState(() => _query = value),
            decoration: InputDecoration(
              hintText: 'Search title, participants or notes',
              prefixIcon: const Icon(Icons.search),
              suffixIcon: _query.isEmpty
                  ? null
                  : IconButton(
                      tooltip: 'Clear search',
                      icon: const Icon(Icons.clear),
                      onPressed: () {
                        _searchController.clear();
                        setState(() => _query = '');
                      },
                    ),
            ),
          ),
        ),
        Expanded(
          child: filtered.isEmpty
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.search_off,
                          size: 48,
                          color: scheme.onSurfaceVariant,
                        ),
                        const SizedBox(height: 10),
                        Text(
                          'No meetings match "$_query".',
                          textAlign: TextAlign.center,
                          style: theme.textTheme.bodyLarge,
                        ),
                      ],
                    ),
                  ),
                )
              : RefreshIndicator(
                  onRefresh: _loadMeetings,
                  child: ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 96),
                    itemCount: filtered.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final meeting = filtered[index];
          final pending = _pendingCount(meeting);
          return Card(
            child: ListTile(
              onTap: () => _openMeeting(meeting),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 8,
              ),
              leading: CircleAvatar(
                backgroundColor: scheme.primaryContainer,
                foregroundColor: scheme.onPrimaryContainer,
                child: const Icon(Icons.groups),
              ),
              title: Text(
                meeting.title,
                style: theme.textTheme.titleMedium,
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Row(
                  children: [
                    Icon(
                      Icons.calendar_today,
                      size: 14,
                      color: scheme.onSurfaceVariant,
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        meeting.date.isEmpty ? 'No date' : meeting.date,
                      ),
                    ),
                  ],
                ),
              ),
              trailing: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: pending > 0
                      ? scheme.tertiaryContainer
                      : scheme.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '$pending pending',
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: pending > 0
                        ? scheme.onTertiaryContainer
                        : scheme.onSurfaceVariant,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    ),
        ),
      ],
    );
  }
}
