import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class WebMobileFrame extends StatelessWidget {
  const WebMobileFrame({required this.child, super.key});

  static const _mobileBreakpoint = 600.0;
  static const _maxFrameWidth = 430.0;
  static const _maxFrameHeight = 900.0;
  static const _desktopGutter = 32.0;

  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (!kIsWeb) return child;

    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth <= _mobileBreakpoint) return child;

        final width = math.min(
          _maxFrameWidth,
          constraints.maxWidth - _desktopGutter * 2,
        );
        final availableHeight = constraints.maxHeight.isFinite
            ? constraints.maxHeight - _desktopGutter * 2
            : _maxFrameHeight;
        final height = math.min(
          _maxFrameHeight,
          math.max(0.0, availableHeight),
        );

        return ColoredBox(
          color: const Color(0xFFE8EAED),
          child: Center(
            child: MediaQuery(
              // Dialogs (showTimePicker, showDatePicker, sheets...) leem a
              // MediaQuery da janela inteira e abrem no layout "landscape",
              // estourando o frame de telemovel. Sobrepor size com o tamanho
              // do frame faz os dialogs abrirem portrait, dentro do frame.
              data: MediaQuery.of(context).copyWith(size: Size(width, height)),
              child: Container(
                width: width,
                height: height,
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x33000000),
                      blurRadius: 32,
                      offset: Offset(0, 12),
                    ),
                  ],
                ),
                child: child,
              ),
            ),
          ),
        );
      },
    );
  }
}
