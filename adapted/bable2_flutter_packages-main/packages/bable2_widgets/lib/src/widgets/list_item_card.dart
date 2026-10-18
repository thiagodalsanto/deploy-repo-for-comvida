import 'package:flutter/material.dart';

class ListItemCard extends StatelessWidget {
  const ListItemCard({
    required this.child,
    required this.actionBarText,
    required this.actionBarColor,
    super.key,
    this.backgroundColor,
    this.actionBarIcon,
    this.actionBarOnPressed,
  });

  final Widget child;
  final String actionBarText;
  final Color actionBarColor;
  final Color? backgroundColor;
  final IconData? actionBarIcon;
  final VoidCallback? actionBarOnPressed;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: backgroundColor,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Child widget
          child,

          // Card action bar
          TextButton(
            style: TextButton.styleFrom(
              minimumSize: const Size.fromHeight(48),
              backgroundColor: actionBarColor,
              shape: const RoundedRectangleBorder(
                borderRadius:
                    BorderRadius.vertical(bottom: Radius.circular(12)),
              ),
            ),
            onPressed: actionBarOnPressed,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(actionBarText),
                const SizedBox(width: 8),
                if (actionBarIcon != null) ...[
                  Icon(actionBarIcon),
                  const SizedBox(width: 8),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
