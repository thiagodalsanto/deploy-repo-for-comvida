import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:bable2_tracking_app/theme/themes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_assistive_ui_components/flutter_assistive_ui_components.dart';

class HomeNavigation extends StatelessWidget {
  const HomeNavigation({required this.onTap, super.key, this.currentIndex = 0});

  final int currentIndex;
  final void Function(int) onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    final progressTheme = UILightTheme.main;
    final goalsTheme = UILightTheme.goals;
    final diaryTheme = UILightTheme.diary;
    final remindersTheme = UILightTheme.reminders;

    return Material(
      elevation: 8,
      child: AssistiveUIBottomBar(
        currentIndex: currentIndex,
        onChanged: onTap,
        items: [
          // Progress
          SalomonBottomBarItem(
            icon: const Icon(Icons.person),
            title: Text(l10n.navigationProgressLabel),
            selectedColor: progressTheme.colorScheme.primary,
          ),

          // Goals
          SalomonBottomBarItem(
            icon: const Icon(Icons.task),
            title: Text(l10n.navigationGoalsLabel),
            selectedColor: goalsTheme.colorScheme.primary,
          ),

          // Diary
          SalomonBottomBarItem(
            icon: const Icon(Icons.menu_book),
            title: Text(l10n.navigationDiaryLabel),
            selectedColor: diaryTheme.colorScheme.primary,
          ),

          // Reminders
          SalomonBottomBarItem(
            icon: const Icon(Icons.timer),
            title: Text(l10n.navigationRemindersLabel),
            selectedColor: remindersTheme.colorScheme.primary,
          ),
        ],
      ),
      // SalomonBottomBar(
      //   currentIndex: currentIndex,
      //   items: [
      //     // Progress
      //     SalomonBottomBarItem(
      //       icon: const Icon(Icons.person),
      //       title: Text(l10n.navigationProgressLabel),
      //       selectedColor: progressTheme.colorScheme.primary,
      //     ),

      //     // Goals
      //     SalomonBottomBarItem(
      //       icon: const Icon(Icons.task),
      //       title: Text(l10n.navigationGoalsLabel),
      //       selectedColor: goalsTheme.colorScheme.primary,
      //     ),

      //     // Diary
      //     SalomonBottomBarItem(
      //       icon: const Icon(Icons.menu_book),
      //       title: Text(l10n.navigationDiaryLabel),
      //       selectedColor: diaryTheme.colorScheme.primary,
      //     ),

      //     // Reminders
      //     SalomonBottomBarItem(
      //       icon: const Icon(Icons.timer),
      //       title: Text(l10n.navigationRemindersLabel),
      //       selectedColor: remindersTheme.colorScheme.primary,
      //     ),
      //   ],
      //   onTap: onTap,
      // ),
    );
  }
}
