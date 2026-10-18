import 'package:bable2_data_api/bable2_data_api.dart';

final diaryListMockData = <DiaryEntrySummary>[
  DiaryEntrySummary(
    id: 'diary-1',
    category: DiaryEntryCategory.conquest,
    type: DiaryEntryType.manual,
    createdAt: DateTime(2026, 1, 11),
    entry: 'Managed a long walk with less fatigue than yesterday.',
  ),
  DiaryEntrySummary(
    id: 'diary-2',
    category: DiaryEntryCategory.fatigueState,
    type: DiaryEntryType.manual,
    createdAt: DateTime(2026, 1, 10),
    entry: 'Felt strong in the morning, tired after lunch.',
  ),
  DiaryEntrySummary(
    id: 'diary-3',
    category: DiaryEntryCategory.feeding,
    type: DiaryEntryType.manual,
    createdAt: DateTime(2026, 1, 9),
    entry: 'Ate meals on schedule and stayed hydrated.',
  ),
];
