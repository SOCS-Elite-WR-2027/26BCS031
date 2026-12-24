# Morning Momentum — Architecture & Project Structure

## Overview
**Morning Momentum** is a mobile-first personal productivity app built with Flutter (Material 3, light + dark themes, offline-first architecture) for:
1. **Backward Planning** — Set a target arrival time, commute, and safety buffer to reverse-calculate your exact leave-door and wake-up times.
2. **Preparation Schedules** — Manage ordered morning prep steps with durations and categories; total prep duration automatically updates your wake-up time.
3. **Reminders** — Configure anchor-relative milestone alerts (`Wake-up`, `Leave door`, `Target arrival`) that auto-adjust when your plan changes.
4. **Punctuality Tracking** — Log actual departure times against your planned door time to track streaks and on-time percentage.

## Folder Structure (`Source-Code/lib/`)
```text
lib/
├── main.dart
├── app/
│   ├── app.dart
│   ├── navigation/app_shell.dart
│   └── state/app_state_scope.dart
├── core/
│   ├── models/
│   │   ├── morning_plan.dart
│   │   ├── prep_step.dart
│   │   ├── punctuality_entry.dart
│   │   └── reminder_rule.dart
│   ├── services/
│   │   ├── reminder_scheduler.dart
│   │   └── storage_service.dart
│   ├── theme/
│   │   ├── app_theme.dart
│   │   └── app_tokens.dart
│   └── utils/
│       └── time_math.dart
├── features/
│   ├── backward_planning/
│   ├── schedules/
│   ├── reminders/
│   └── punctuality/
└── shared/
    └── widgets/
```
