import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_assistive_ui_components/flutter_assistive_ui_components.dart';

class HomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  const HomeAppBar({super.key, this.actionDialogBuilder});

  final Widget Function(BuildContext)? actionDialogBuilder;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final filterActionWidth = (MediaQuery.sizeOf(context).width * 0.5)
        .clamp(160.0, 240.0)
        .toDouble();
    final colorScheme = Theme.of(context).colorScheme;
    // Mesma escala do texto do título "Menu" na AppBar: fica visível
    // e cresce junto com o preset (o AssistiveUITextButton multiplica
    // o fontSize pelo multiplicador ativo).
    final menuFontSize =
        Theme.of(context).appBarTheme.titleTextStyle?.fontSize ??
        Theme.of(context).textTheme.titleLarge?.fontSize ??
        20.0;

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
      actions: [
        if (actionDialogBuilder != null) ...[
          SizedBox(
            width: filterActionWidth,
            height: kToolbarHeight,
            child: Align(
              alignment: Alignment.centerRight,
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerRight,
                child: AssistiveUITextButton(
                  onPressed: () {
                    showDialog<void>(
                      context: context,
                      barrierDismissible: false,
                      builder: actionDialogBuilder!,
                    );
                  },
                  icon: Icons.filter_list,
                  label: l10n.listFilters.toUpperCase(),
                  size: const Size(200, 56),
                  fontColor: colorScheme.primary,
                  fontSize: menuFontSize,
                  showFeedback: false,
                ),
              ),
            ),
          ),
        ],
      ],
    );
  }
}
