import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:flutter/material.dart';

class HomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  const HomeAppBar({super.key, this.actionDialogBuilder});

  final Widget Function(BuildContext)? actionDialogBuilder;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    void openDrawer() {
      Scaffold.of(context).openDrawer();
    }

    return AppBar(
      leading: IconButton(onPressed: openDrawer, icon: const Icon(Icons.menu)),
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
      actions: [
        if (actionDialogBuilder != null) ...[
          TextButton.icon(
            onPressed: () {
              showDialog<void>(
                context: context,
                barrierDismissible: false,
                builder: actionDialogBuilder!,
              );
            },
            icon: const Icon(Icons.filter_list),
            label: Text(l10n.listFilters.toUpperCase()),
          ),
        ],
      ],
    );
  }
}
