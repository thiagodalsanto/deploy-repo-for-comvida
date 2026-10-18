// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

class ElevatedButtonIcon extends StatelessWidget {
  const ElevatedButtonIcon({
    required this.onPressed,
    required this.icon,
    required this.label,
    super.key,
    this.onLongPress,
    this.onHover,
    this.onFocusChange,
    this.style,
    this.focusNode,
    this.autofocus,
    this.clipBehavior,
    this.statesController,
    this.swapIconLabel = false,
  });

  final VoidCallback? onPressed;
  final VoidCallback? onLongPress;
  final ValueChanged<bool>? onHover;
  final ValueChanged<bool>? onFocusChange;
  final ButtonStyle? style;
  final FocusNode? focusNode;
  final bool? autofocus;
  final Clip? clipBehavior;
  final MaterialStatesController? statesController;
  final Widget icon;
  final Widget label;
  final bool swapIconLabel;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      onLongPress: onLongPress,
      onHover: onHover,
      onFocusChange: onFocusChange,
      style: swapIconLabel
          ? ButtonStyle(
              padding: MaterialStatePropertyAll(
                ButtonStyleButton.scaledPadding(
                  const EdgeInsetsDirectional.fromSTEB(16, 0, 12, 0),
                  const EdgeInsets.symmetric(horizontal: 8),
                  const EdgeInsetsDirectional.fromSTEB(4, 0, 8, 0),
                  MediaQuery.textScalerOf(context).textScaleFactor,
                ),
              ),
            ).merge(style)
          : style,
      focusNode: focusNode,
      autofocus: autofocus ?? false,
      clipBehavior: clipBehavior,
      statesController: statesController,
      icon: swapIconLabel ? label : icon,
      label: swapIconLabel ? icon : label,
    );
  }
}
