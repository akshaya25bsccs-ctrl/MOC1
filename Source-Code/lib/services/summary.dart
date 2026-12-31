import '../models/meeting.dart';

class SummaryService {
  static String build(Meeting meeting) {
    final buffer = StringBuffer();
    buffer.writeln('MEETING SUMMARY');
    buffer.writeln('Title: ${meeting.title}');
    buffer.writeln(
      'Date: ${meeting.date.trim().isEmpty ? 'Not set' : meeting.date.trim()}',
    );
    buffer.writeln(
      'Participants: ${meeting.attendees.trim().isEmpty ? 'None' : meeting.attendees.trim()}',
    );

    if (meeting.notes.trim().isNotEmpty) {
      buffer.writeln();
      buffer.writeln('Notes:');
      buffer.writeln(meeting.notes.trim());
    }

    final decisions = meeting.decision
        .split(RegExp(r'\r?\n'))
        .map((line) => line.trim())
        .where((line) => line.isNotEmpty)
        .toList();

    buffer.writeln();
    buffer.writeln('Decisions:');
    if (decisions.isEmpty) {
      buffer.writeln('- None');
    } else {
      for (final decision in decisions) {
        buffer.writeln('- $decision');
      }
    }

    buffer.writeln();
    buffer.writeln('Tasks:');
    if (meeting.actionItems.isEmpty) {
      buffer.writeln('- None');
    } else {
      for (final item in meeting.actionItems) {
        final assignee =
            item.assignee.trim().isEmpty ? 'Unassigned' : item.assignee.trim();
        final deadline =
            item.deadline.trim().isEmpty ? 'No deadline' : item.deadline.trim();
        final status = item.isDone ? 'Done' : 'Pending';
        buffer.writeln(
          '- ${item.title} | Assignee: $assignee | Deadline: $deadline | $status',
        );
      }
    }

    return buffer.toString().trim();
  }

  static String buildAll(List<Meeting> meetings) {
    if (meetings.isEmpty) {
      return 'MEETING SUMMARY\n\nNo meetings available.';
    }
    return meetings.map((meeting) => build(meeting)).join('\n\n---\n\n');
  }
}
