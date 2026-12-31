import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/meeting.dart';

class MeetingStorage {
  static const String _meetingsKey = 'meeting_memo_meetings_v1';

  Future<List<Meeting>> loadMeetings() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_meetingsKey);

    if (raw == null || raw.trim().isEmpty) {
      final samples = _sampleMeetings();
      await saveMeetings(samples);
      return samples;
    }

    try {
      final decoded = jsonDecode(raw);
      if (decoded is! List) {
        final samples = _sampleMeetings();
        await saveMeetings(samples);
        return samples;
      }

      final meetings = <Meeting>[];
      for (final entry in decoded) {
        if (entry is Map) {
          meetings.add(Meeting.fromMap(Map<String, dynamic>.from(entry)));
        }
      }

      if (meetings.isEmpty) {
        final samples = _sampleMeetings();
        await saveMeetings(samples);
        return samples;
      }
      return meetings;
    } catch (_) {
      final samples = _sampleMeetings();
      await saveMeetings(samples);
      return samples;
    }
  }

  Future<void> saveMeetings(List<Meeting> meetings) async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(meetings.map((m) => m.toMap()).toList());
    await prefs.setString(_meetingsKey, encoded);
  }

  Future<void> clearMeetings() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_meetingsKey);
  }

  List<Meeting> _sampleMeetings() {
    return [
      Meeting(
        id: 'sample-1',
        title: 'Weekly Team Sync',
        date: '2026-12-28',
        attendees: 'Akshaya, Priya, Arun',
        notes: 'Reviewed sprint progress, blockers and upcoming release tasks.',
        actionItems: [
          ActionItem(
            title: 'Prepare release checklist',
            assignee: 'Akshaya',
            deadline: '2027-01-03',
          ),
          ActionItem(
            title: 'Share updated sprint board',
            assignee: 'Priya',
            deadline: '2027-01-02',
            isDone: true,
          ),
        ],
      ),
      Meeting(
        id: 'sample-2',
        title: 'Client Requirements Review',
        date: '2026-12-29',
        attendees: 'Akshaya, Arun, Client Team',
        notes: 'Finalized dashboard requirements and reporting timeline.',
        actionItems: [
          ActionItem(
            title: 'Send revised scope document',
            assignee: 'Arun',
            deadline: '2027-01-04',
          ),
        ],
      ),
      Meeting(
        id: 'sample-3',
        title: 'Design Feedback Session',
        date: '2026-12-30',
        attendees: 'Priya, Akshaya',
        notes: 'Reviewed Material 3 theme, colors and mobile layouts.',
        actionItems: [
          ActionItem(
            title: 'Update theme contrast',
            assignee: 'Priya',
            deadline: '2027-01-05',
          ),
          ActionItem(
            title: 'Finalize sample screens',
            assignee: 'Akshaya',
            deadline: '2027-01-06',
          ),
        ],
      ),
    ];
  }
}
