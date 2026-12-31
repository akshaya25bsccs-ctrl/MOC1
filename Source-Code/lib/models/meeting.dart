class ActionItem {
  String title;
  String assignee;
  String deadline;
  bool isDone;

  ActionItem({
    required this.title,
    this.assignee = '',
    this.deadline = '',
    this.isDone = false,
  });

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'assignee': assignee,
      'deadline': deadline,
      'isDone': isDone,
    };
  }

  factory ActionItem.fromMap(Map<String, dynamic> map) {
    return ActionItem(
      title: map['title'] as String? ?? '',
      assignee: map['assignee'] as String? ?? '',
      deadline: map['deadline'] as String? ?? '',
      isDone: map['isDone'] as bool? ?? false,
    );
  }

  ActionItem copyWith({
    String? title,
    String? assignee,
    String? deadline,
    bool? isDone,
  }) {
    return ActionItem(
      title: title ?? this.title,
      assignee: assignee ?? this.assignee,
      deadline: deadline ?? this.deadline,
      isDone: isDone ?? this.isDone,
    );
  }
}

class Meeting {
  String id;
  String title;
  String date;
  String attendees;
  String notes;
  String decision;
  List<ActionItem> actionItems;

  Meeting({
    required this.id,
    required this.title,
    this.date = '',
    this.attendees = '',
    this.notes = '',
    this.decision = '',
    List<ActionItem>? actionItems,
  }) : actionItems = actionItems ?? <ActionItem>[];

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'date': date,
      'attendees': attendees,
      'notes': notes,
      'decision': decision,
      'actionItems': actionItems.map((item) => item.toMap()).toList(),
    };
  }

  factory Meeting.fromMap(Map<String, dynamic> map) {
    final rawItems = map['actionItems'];
    final items = <ActionItem>[];
    if (rawItems is List) {
      for (final entry in rawItems) {
        if (entry is Map) {
          items.add(
            ActionItem.fromMap(Map<String, dynamic>.from(entry)),
          );
        }
      }
    }
    return Meeting(
      id: map['id'] as String? ?? '',
      title: map['title'] as String? ?? '',
      date: map['date'] as String? ?? '',
      attendees: map['attendees'] as String? ?? '',
      notes: map['notes'] as String? ?? '',
      decision: map['decision'] as String? ?? '',
      actionItems: items,
    );
  }

  Meeting copyWith({
    String? id,
    String? title,
    String? date,
    String? attendees,
    String? notes,
    String? decision,
    List<ActionItem>? actionItems,
  }) {
    return Meeting(
      id: id ?? this.id,
      title: title ?? this.title,
      date: date ?? this.date,
      attendees: attendees ?? this.attendees,
      notes: notes ?? this.notes,
      decision: decision ?? this.decision,
      actionItems: actionItems ?? this.actionItems,
    );
  }
}
