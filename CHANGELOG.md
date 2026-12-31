# Changelog

All notable commit-by-commit progressions for this project are documented in this file (most recent first).

---

## [cfe93e3] - 2026-12-31 14:25:40 IST

- **Progression**: `f964c53` --> `d52cbf5` --> `cfe93e3`
- **Old Commit Hash**: `f964c53` (changelog commit: `d52cbf5`)
- **New Commit Hash**: `cfe93e3`
- **Timestamp (IST)**: `2026-12-31 14:25:40 IST`
- **Commit Message**: `24 readme`

### Progression Summary
Updated README.md with MeetingMemo description, features, tech stack and project structure.
Added run instructions, APK build steps and testing table.
Added screenshots section placeholder for future app captures.

### Keylogger Report
Keylogger log contents were not read or committed.
Session log files remain excluded from version control.
Only README.md and changelog changed.

---

## [f964c53] - 2026-12-31 13:35:22 IST

- **Progression**: `8fb7d62` --> `9891a82` --> `f964c53`
- **Old Commit Hash**: `8fb7d62` (changelog commit: `9891a82`)
- **New Commit Hash**: `f964c53`
- **Timestamp (IST)**: `2026-12-31 13:35:22 IST`
- **Commit Message**: `23 fix errors`

### Progression Summary
Ran flutter pub get and flutter analyze --no-pub for Source-Code.
Restored package resolution after moving the app into Source-Code and removed unused placeholder widget warning.
Analysis now reports no errors or warnings (only one info lint remains).

### Keylogger Report
Keylogger log contents were not read or committed.
Session log files remain excluded from version control.
Only home screen warning cleanup and changelog changed.

---

## [8fb7d62] - 2026-12-31 13:24:12 IST

- **Progression**: `640d0b6` --> `6ea8498` --> `8fb7d62`
- **Old Commit Hash**: `640d0b6` (changelog commit: `6ea8498`)
- **New Commit Hash**: `8fb7d62`
- **Timestamp (IST)**: `2026-12-31 13:24:12 IST`
- **Commit Message**: `22 polish`

### Progression Summary
Polished Material 3 cards with rounded outlined styling and consistent spacing.
Improved empty states on Home, Tracker and Summary with icon badges and padded cards.
Adjusted Home stat card sizing and text overflow handling to avoid layout overflow.

### Keylogger Report
Keylogger log contents were not read or committed.
Session log files remain excluded from version control.
Only theme and screen styling plus changelog changed.

---

## [640d0b6] - 2026-12-31 13:19:47 IST

- **Progression**: `8c72f6e` --> `2fb020e` --> `640d0b6`
- **Old Commit Hash**: `8c72f6e` (changelog commit: `2fb020e`)
- **New Commit Hash**: `640d0b6`
- **Timestamp (IST)**: `2026-12-31 13:19:47 IST`
- **Commit Message**: `21 stats`

### Progression Summary
Added four stat cards at the top of Home meetings tab.
Cards show total meetings, pending tasks, overdue tasks and completed tasks across all meetings.
Counts are calculated from stored meetings and reuse the Material 3 theme colors.

### Keylogger Report
Keylogger log contents were not read or committed.
Session log files remain excluded from version control.
Only home screen and changelog changed.

---

## [8c72f6e] - 2026-12-31 13:17:59 IST

- **Progression**: `f08b4e7` --> `308b807` --> `8c72f6e`
- **Old Commit Hash**: `f08b4e7` (changelog commit: `308b807`)
- **New Commit Hash**: `8c72f6e`
- **Timestamp (IST)**: `2026-12-31 13:17:59 IST`
- **Commit Message**: `20 email`

### Progression Summary
Added Email button on SummaryScreen using url_launcher.
Opens a mailto link with the selected meeting title as subject and generated summary as body.
Shows snackbars when no email app is available or launch fails.

### Keylogger Report
Keylogger log contents were not read or committed.
Session log files remain excluded from version control.
Only summary screen and changelog changed.

---

## [f08b4e7] - 2026-12-31 13:15:25 IST

- **Progression**: `60fe804` --> `b244126` --> `f08b4e7`
- **Old Commit Hash**: `60fe804` (changelog commit: `b244126`)
- **New Commit Hash**: `f08b4e7`
- **Timestamp (IST)**: `2026-12-31 13:15:25 IST`
- **Commit Message**: `19 summary screen`

### Progression Summary
Added SummaryScreen with meeting dropdown, generated summary text and Copy Summary button.
Copy uses Clipboard and shows a snackbar confirmation.
Handles loading, error, empty states and refresh; wired to Home Summary tab.

### Keylogger Report
Keylogger log contents were not read or committed.
Session log files remain excluded from version control.
Only summary screen, home screen and changelog changed.

---

## [60fe804] - 2026-12-31 13:11:57 IST

- **Progression**: `4f79483` --> `64e4bc7` --> `60fe804`
- **Old Commit Hash**: `4f79483` (changelog commit: `64e4bc7`)
- **New Commit Hash**: `60fe804`
- **Timestamp (IST)**: `2026-12-31 13:11:57 IST`
- **Commit Message**: `18 summary service`

### Progression Summary
Added SummaryService in Source-Code/lib/services/summary.dart.
Builds clean meeting summary text including details, notes, decisions and tasks.
Each task includes assignee, deadline and pending/done status; added multi-meeting summary support.

### Keylogger Report
Keylogger log contents were not read or committed.
Session log files remain excluded from version control.
Only summary service and changelog changed.

---

## [4f79483] - 2026-12-31 13:08:46 IST

- **Progression**: `7a55085` --> `5cf957c` --> `4f79483`
- **Old Commit Hash**: `7a55085` (changelog commit: `5cf957c`)
- **New Commit Hash**: `4f79483`
- **Timestamp (IST)**: `2026-12-31 13:08:46 IST`
- **Commit Message**: `17 search`

### Progression Summary
Added search bar to Home meetings tab.
Filters meetings case-insensitively by title, participants and notes.
Includes clear button and no-results message while preserving pull-to-refresh.

### Keylogger Report
Keylogger log contents were not read or committed.
Session log files remain excluded from version control.
Only home screen and changelog changed.

---

## [7a55085] - 2026-12-31 13:05:22 IST

- **Progression**: `f86e9d0` --> `ff2ed58` --> `7a55085`
- **Old Commit Hash**: `f86e9d0` (changelog commit: `ff2ed58`)
- **New Commit Hash**: `7a55085`
- **Timestamp (IST)**: `2026-12-31 13:05:22 IST`
- **Commit Message**: `16 tracker filters`

### Progression Summary
Added filter chips All, Pending, Done and Overdue to TrackerScreen.
Tracker now loads all action items so done tasks can be viewed and reopened via checkbox.
Added per-filter empty messages while keeping overdue-first sorting and storage persistence.

### Keylogger Report
Keylogger log contents were not read or committed.
Session log files remain excluded from version control.
Only tracker screen and changelog changed.

---

## [f86e9d0] - 2026-12-31 13:03:06 IST

- **Progression**: `655fb53` --> `c3e80f9` --> `f86e9d0`
- **Old Commit Hash**: `655fb53` (changelog commit: `c3e80f9`)
- **New Commit Hash**: `f86e9d0`
- **Timestamp (IST)**: `2026-12-31 13:03:06 IST`
- **Commit Message**: `15 tracker`

### Progression Summary
Added TrackerScreen listing all pending action items across meetings.
Each task shows assignee, meeting title, deadline and checkbox with overdue tasks sorted first in red.
Checking a task marks it done and saves to storage; Home Tracker tab now opens the screen.

### Keylogger Report
Keylogger log contents were not read or committed.
Session log files remain excluded from version control.
Only tracker screen, home screen and changelog changed.

---

## [655fb53] - 2026-12-31 13:00:36 IST

- **Progression**: `87181ff` --> `dda5c5d` --> `655fb53`
- **Old Commit Hash**: `87181ff` (changelog commit: `dda5c5d`)
- **New Commit Hash**: `655fb53`
- **Timestamp (IST)**: `2026-12-31 13:00:36 IST`
- **Commit Message**: `14 navigation`

### Progression Summary
Added Material 3 bottom navigation with Meeting, Tracker and Summary tabs.
Tracker and Summary tabs show placeholder screens while Meeting keeps the existing list.
App bar title, refresh action and New Meeting button adapt to the selected tab.

### Keylogger Report
Keylogger log contents were not read or committed.
Session log files remain excluded from version control.
Only home screen and changelog changed.

---

## [87181ff] - 2026-12-31 12:57:08 IST

- **Progression**: `8021ff5` --> `43cc37b` --> `87181ff`
- **Old Commit Hash**: `8021ff5` (changelog commit: `43cc37b`)
- **New Commit Hash**: `87181ff`
- **Timestamp (IST)**: `2026-12-31 12:57:08 IST`
- **Commit Message**: `13 decisions`

### Progression Summary
Decision section on MeetingDetailScreen now lists individual decisions.
Added Add Decision dialog with input field and per-decision delete action.
All decision additions and deletions are persisted to storage.

### Keylogger Report
Keylogger log contents were not read or committed.
Session log files remain excluded from version control.
Only detail screen and changelog changed.

---

## [8021ff5] - 2026-12-31 12:55:37 IST

- **Progression**: `a17ec2c` --> `8f45d8f` --> `8021ff5`
- **Old Commit Hash**: `a17ec2c` (changelog commit: `8f45d8f`)
- **New Commit Hash**: `8021ff5`
- **Timestamp (IST)**: `2026-12-31 12:55:37 IST`
- **Commit Message**: `12 task actions`

### Progression Summary
Action items now support checkbox completion, per-item delete and overdue detection.
Overdue deadlines are highlighted in red with an Overdue label and completion state is saved.
Deleting an action item persists to storage and restores the item if saving fails.

### Keylogger Report
Keylogger log contents were not read or committed.
Session log files remain excluded from version control.
Only detail screen and changelog changed.

---

## [a17ec2c] - 2026-12-31 12:52:56 IST

- **Progression**: `83c1eb3` --> `35e323a` --> `a17ec2c`
- **Old Commit Hash**: `83c1eb3` (changelog commit: `35e323a`)
- **New Commit Hash**: `a17ec2c`
- **Timestamp (IST)**: `2026-12-31 12:52:56 IST`
- **Commit Message**: `11 and add task`

### Progression Summary
Added Add Action Item button and dialog on MeetingDetailScreen.
Dialog includes task title, assignee and deadline date picker with validation.
New action items are appended to the meeting and saved to storage.

### Keylogger Report
Keylogger log contents were not read or committed.
Session log files remain excluded from version control.
Only detail screen and changelog changed.

---

## [83c1eb3] - 2026-12-31 12:49:06 IST

- **Progression**: `e20aba6` --> `2339ae1` --> `83c1eb3`
- **Old Commit Hash**: `e20aba6` (changelog commit: `2339ae1`)
- **New Commit Hash**: `83c1eb3`
- **Timestamp (IST)**: `2026-12-31 12:49:06 IST`
- **Commit Message**: `10 auto separete`

### Progression Summary
Added Auto Separate button on MeetingDetailScreen.
Button runs NotesParser on meeting notes and fills decisions and action items without duplicates.
Updated meeting is saved back to storage and a summary snackbar is shown.

### Keylogger Report
Keylogger log contents were not read or committed.
Session log files remain excluded from version control.
Only detail screen and changelog changed.

---

## [e20aba6] - 2026-12-31 12:45:37 IST

- **Progression**: `bdf488b` --> `e75a3dc` --> `e20aba6`
- **Old Commit Hash**: `bdf488b` (changelog commit: `e75a3dc`)
- **New Commit Hash**: `e20aba6`
- **Timestamp (IST)**: `2026-12-31 12:45:37 IST`
- **Commit Message**: `09  parser`

### Progression Summary
Added NotesParser in Source-Code/lib/services/parser.dart.
Lines containing decided or decision are collected as decisions.
Lines containing todo, task or action become ActionItem entries with simple prefix cleanup.

### Keylogger Report
Keylogger log contents were not read or committed.
Session log files remain excluded from version control.
Only the parser service and changelog changed.

---

## [bdf488b] - 2026-12-31 12:42:03 IST

- **Progression**: `274c8f4` --> `5c2c898` --> `bdf488b`
- **Old Commit Hash**: `274c8f4` (changelog commit: `5c2c898`)
- **New Commit Hash**: `bdf488b`
- **Timestamp (IST)**: `2026-12-31 12:42:03 IST`
- **Commit Message**: `08 edit delete`

### Progression Summary
Added edit notes dialog to MeetingDetailScreen with persistence to storage.
Added delete meeting action with confirmation dialog that removes the meeting and returns to Home.
Home refreshes meeting list after returning from details.

### Keylogger Report
Keylogger log contents were not read or committed.
Session log files remain excluded from version control.
Only detail screen and changelog changed.

---

## [274c8f4] - 2026-12-31 12:40:07 IST

- **Progression**: `0b78d7d` --> `4df7db4` --> `274c8f4`
- **Old Commit Hash**: `0b78d7d` (changelog commit: `4df7db4`)
- **New Commit Hash**: `274c8f4`
- **Timestamp (IST)**: `2026-12-31 12:40:07 IST`
- **Commit Message**: `07 details`

### Progression Summary
Added MeetingDetailScreen showing title, date, participants, notes, decision and action items.
Action items can be marked done from details and changes persist to storage.
Added decision field to Meeting model and create form; Home cards now open details on tap.

### Keylogger Report
Keylogger log contents were not read or committed.
Session log files remain excluded from version control.
Only meeting model, detail screen, home/create screens and changelog changed.

---

## [0b78d7d] - 2026-12-31 12:35:49 IST

- **Progression**: `8374595` --> `56de872` --> `0b78d7d`
- **Old Commit Hash**: `8374595` (changelog commit: `56de872`)
- **New Commit Hash**: `0b78d7d`
- **Timestamp (IST)**: `2026-12-31 12:35:49 IST`
- **Commit Message**: `06 create meeting`

### Progression Summary
Added CreateMeetingScreen with title, date picker, participants, notes and save form validation.
Saves new meetings through MeetingStorage and returns to Home on success.
Connected HomeScreen New Meeting button to open the form and reload the meeting list.

### Keylogger Report
Keylogger log contents were not read or committed.
Session log files remain excluded from version control.
Only create screen, home screen and changelog changed.

---

## [8374595] - 2026-12-31 12:33:21 IST

- **Progression**: `1d40b35` --> `10e96f9` --> `8374595`
- **Old Commit Hash**: `1d40b35` (changelog commit: `10e96f9`)
- **New Commit Hash**: `8374595`
- **Timestamp (IST)**: `2026-12-31 12:33:21 IST`
- **Commit Message**: `05 home`

### Progression Summary
Added HomeScreen listing meetings with title, date and pending action count.
Loads meetings from MeetingStorage with loading, empty and error states plus refresh support.
Wired HomeScreen as the app home and added a New Meeting button with updated widget test.

### Keylogger Report
Keylogger log contents were not read or committed.
Session log files remain excluded from version control.
Only home screen, main entry, widget test and changelog changed.

---

## [1d40b35] - 2026-12-31 12:30:31 IST

- **Progression**: `1e82c47` --> `517d8b1` --> `1d40b35`
- **Old Commit Hash**: `1e82c47` (changelog commit: `517d8b1`)
- **New Commit Hash**: `1d40b35`
- **Timestamp (IST)**: `2026-12-31 12:30:31 IST`
- **Commit Message**: `04 storage`

### Progression Summary
Added MeetingStorage in Source-Code/lib/services/storage.dart.
Implements JSON save/load/clear of meetings using shared_preferences.
Seeds three sample meetings on first run or when stored data is empty or invalid.

### Keylogger Report
Keylogger log contents were not read or committed.
Session log files remain excluded from version control.
Only the storage service and changelog were changed.

---

## [1e82c47] - 2026-12-31 12:24:57 IST

- **Progression**: `b2a75e6` --> `9ff2173` --> `1e82c47`
- **Old Commit Hash**: `b2a75e6` (changelog commit: `9ff2173`)
- **New Commit Hash**: `1e82c47`
- **Timestamp (IST)**: `2026-12-31 12:24:57 IST`
- **Commit Message**: `03 models`

### Progression Summary
Added Meeting and ActionItem model classes in Source-Code/lib/models/meeting.dart.
Both classes support toMap and fromMap serialization, with ActionItem storing title, assignee, deadline and isDone.
Added copyWith helpers and default values for optional fields.

### Keylogger Report
Keylogger log contents were not read or committed.
Session log files remain excluded from version control.
Only the new models file and changelog were changed.

---

## [b2a75e6] - 2026-12-31 12:17:23 IST

- **Progression**: `151be50` --> `b2a75e6`
- **Old Commit Hash**: `151be50`
- **New Commit Hash**: `b2a75e6`
- **Timestamp (IST)**: `2026-12-31 12:17:23 IST`
- **Commit Message**: `03 template structure`

### Progression Summary
Moved the Flutter app from the repository root into Source-Code/ to match the common template layout.
Added template workflow files: .agents, setup, assets, CHANGELOG.md, opencode.json and PROMPT.md.
Resolved merge-conflict markers in setup docs and ignored the nested greatest/ template clone.
Kept apk/.gitkeep and the existing MeetingMemo theme and dependencies intact.

### Keylogger Report
Keylogger log contents were not read or committed.
Session log files were excluded from version control via .gitignore.
The commit contains only template structure and source code changes.

---

## [a2b4a70] - 2026-12-10 23:51:22 IST

- **Progression**: `a46535e` --> `57bde24` --> `a2b4a70`
- **Old Commit Hash**: `a46535e`
- **New Commit Hash**: `a2b4a70`
- **Timestamp (IST)**: `2026-12-10 23:51:22 IST`
- **Commit Message**: `chore(template): single-copy agent layout and 5-step build prompt`

### Progression Summary
Removed the duplicate root .agents/, keylogger/ and .opencode/commands copies so setup/ is the single home for the agent.
Added a root opencode.json that registers the nested skill, loads setup/AGENTS.md and defines /commit from setup/COMMIT_COMMAND.md.
Renamed the app folder SRC/ to Source-Code/ and rewrote PROMPT.md as a five-step build plan with commit checkpoints, screenshots, APK and AAB output.
Deleted the 53.63 MB apk/app-release.apk artifact and repointed setup docs, SKILL.md and update_changelog.py to setup/ paths.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-10__22-20-26.log (6.8 KB) covers this session in VS Code on application-02.
It records the OpenCode chat asking which files matter, the request to stop duplicating the agent, and the SRC to Source-Code rename.
It also shows edits to PROMPT.md, README.md and COMMIT_COMMAND.md, plus typing /commit.
A newer log, 2026-12-10__23-00-00.log, is empty, and no root keylogger/ logs exist because that folder was removed.

---

## [a46535e] - 2026-12-10 22:34:40 IST

- **Progression**: `None (Initial Commit)` --> `a46535e`
- **Old Commit Hash**: `None (Initial Commit)`
- **New Commit Hash**: `a46535e`
- **Timestamp (IST)**: `2026-12-10 22:34:40 IST`
- **Commit Message**: `first commit on the opencode`

### Progression Summary
Added the commit-progression-changelog-builder skill and the /commit slash command.
Documented the mandatory two-commit changelog workflow in AGENTS.md and PROMPT.md.
Promoted the keylogger to keylogger/ with logs/.gitkeep tracked and binaries/logs ignored.
Captured the initial project template (docs, assets, APK) in the repository's first commit.

### Keylogger Report
keylogger/Windows/logs/ contains only .gitkeep; no promoted-keylogger .log exists for this session.
The active keylogger is klog_main.exe (pid 11636) running from setup/keylogger/Windows/, writing to setup logs.
Its newest log, 2026-12-10__22-20-26.log, records the VS Code edits and git add/commit typing behind this commit.
No root-path keylog matched this commit; start the promoted keylogger/Windows copy to populate that folder.

---
