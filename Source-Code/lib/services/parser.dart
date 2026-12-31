import '../models/meeting.dart';

class ParsedNotes {
  final List<String> decisions;
  final List<ActionItem> actionItems;

  ParsedNotes({
    List<String>? decisions,
    List<ActionItem>? actionItems,
  })  : decisions = decisions ?? <String>[],
        actionItems = actionItems ?? <ActionItem>[];
}

class NotesParser {
  static ParsedNotes parse(String notes) {
    final decisions = <String>[];
    final actionItems = <ActionItem>[];

    final lines = notes.split(RegExp(r'\r?\n'));
    for (final rawLine in lines) {
      final line = rawLine.trim();
      if (line.isEmpty) continue;

      final lower = line.toLowerCase();

      if (lower.contains('decided') || lower.contains('decision')) {
        decisions.add(line);
      } else if (lower.contains('todo') ||
          lower.contains('task') ||
          lower.contains('action')) {
        actionItems.add(ActionItem(title: _cleanTitle(line)));
      }
    }

    return ParsedNotes(decisions: decisions, actionItems: actionItems);
  }

  static String _cleanTitle(String line) {
    return line
        .replaceFirst(RegExp(r'^[-*•]\s*'), '')
        .replaceFirst(
          RegExp(
            r'^(todo|to-do|task|action(\s*item)?)\s*[:\-]?\s*',
            caseSensitive: false,
          ),
          '',
        )
        .trim();
  }
}
