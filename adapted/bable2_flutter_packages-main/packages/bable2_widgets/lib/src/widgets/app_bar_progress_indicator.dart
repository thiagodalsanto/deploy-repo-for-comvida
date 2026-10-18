import 'package:flutter/material.dart';

const double _kAppBarProgressIndicatorHeight = 4;

class AppBarProgressIndicator extends LinearProgressIndicator
    implements PreferredSizeWidget {
  const AppBarProgressIndicator({
    super.key,
    super.value,
    super.backgroundColor,
    super.color,
    super.valueColor,
    super.minHeight,
    super.semanticsLabel,
    super.semanticsValue,
  });

  @override
  Size get preferredSize =>
      const Size.fromHeight(_kAppBarProgressIndicatorHeight);
}
