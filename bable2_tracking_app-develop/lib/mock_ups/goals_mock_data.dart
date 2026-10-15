import 'package:bable2_data_api/bable2_data_api.dart';

final goalsListMockData = <GoalSummary>[
  GoalSummary(
    id: 'goal-1',
    goal: 'Complete physiotherapy routine',
    createdAt: DateTime(2026, 1, 6),
    startedAt: DateTime(2026, 1, 10),
  ),
  GoalSummary(
    id: 'goal-2',
    goal: 'Practice balance exercises',
    createdAt: DateTime(2026, 1, 3),
    startedAt: DateTime(2026, 1, 12),
  ),
  GoalSummary(id: 'goal-3', goal: 'Prepare meal plan for the week', createdAt: DateTime(2026, 1, 1)),
];
