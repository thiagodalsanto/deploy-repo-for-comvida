import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_assistive_ui_components/flutter_assistive_ui_components.dart';

class HomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  const HomeAppBar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    void openDrawer() {
      Scaffold.of(context).openDrawer();
    }

    return AppBar(
      leading: AssistiveUIIconButton(
        icon: Icons.menu,
        onPressed: openDrawer,
        iconColor: Theme.of(context).colorScheme.onSurface,
        color: Colors.transparent,
        size: const Size(48, 48),
        iconSize: 24,
        enableHaptic: false,
        showFeedback: false,
      ),
      title: GestureDetector(
        onTap: openDrawer,
        child: Align(
          alignment: Alignment.centerLeft,
          child: FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(l10n.labelMenu, maxLines: 1, softWrap: false),
          ),
        ),
      ),
      centerTitle: false,
    );
  }
}
