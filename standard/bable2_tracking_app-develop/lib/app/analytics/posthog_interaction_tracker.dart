import 'dart:developer';

import 'package:bable2_tracking_app/app/analytics/posthog_analytics.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

class PostHogInteractionTracker extends StatefulWidget {
  const PostHogInteractionTracker({required this.child, super.key});

  final Widget child;

  @override
  State<PostHogInteractionTracker> createState() =>
      _PostHogInteractionTrackerState();
}

class _PostHogInteractionTrackerState extends State<PostHogInteractionTracker> {
  static const _tapMovementThreshold = 18.0;

  final Map<int, _PointerStart> _pointerStarts = {};

  void _onPointerDown(PointerDownEvent event) {
    if (event.kind != PointerDeviceKind.touch) return;

    _pointerStarts[event.pointer] = _PointerStart(
      position: event.position,
      screenName: PostHogAnalytics.currentScreen,
      screenPath: PostHogAnalytics.currentScreenPath,
    );
  }

  void _onPointerUp(PointerUpEvent event) {
    final start = _pointerStarts.remove(event.pointer);
    if (start == null ||
        (event.position - start.position).distance > _tapMovementThreshold) {
      return;
    }

    final renderView = RendererBinding.instance.renderViews
        .cast<RenderView?>()
        .firstWhere(
          (view) => view?.flutterView.viewId == event.viewId,
          orElse: () => null,
        );
    if (renderView == null) {
      log(
        'PostHog tap tracking could not find the Flutter view for pointer ${event.pointer}.',
      );
      return;
    }

    final hitTestResult = HitTestResult();
    renderView.hitTest(hitTestResult, position: event.position);

    final semanticTargets = hitTestResult.path
        .map((entry) => entry.target)
        .whereType<RenderSemanticsAnnotations>()
        .where((renderObject) {
          final properties = renderObject.properties;
          return properties.onTap != null ||
              properties.onLongPress != null ||
              properties.onIncrease != null ||
              properties.onDecrease != null ||
              properties.button == true ||
              properties.textField == true ||
              properties.checked != null ||
              properties.toggled != null ||
              properties.selected != null;
        })
        .toList(growable: false);

    final gestureTargets = hitTestResult.path
        .map((entry) => entry.target)
        .whereType<RenderSemanticsGestureHandler>()
        .where(
          (renderObject) =>
              renderObject.onTap != null || renderObject.onLongPress != null,
        )
        .toList(growable: false);

    final isInteractive =
        semanticTargets.isNotEmpty || gestureTargets.isNotEmpty;
    final label = _targetLabel(hitTestResult, semanticTargets);
    final semanticProperties = semanticTargets
        .map((target) => target.properties)
        .firstOrNull;
    final role = _targetRole(semanticProperties);
    final identifier = semanticProperties?.identifier?.trim();

    PostHogAnalytics.recordTap(
      isInteractive: isInteractive,
      screenName: start.screenName,
      screenPath: start.screenPath,
      targetLabel: label,
      targetRole: role,
      targetIdentifier: identifier,
      x: event.position.dx,
      y: event.position.dy,
    ).catchError((Object error, StackTrace stackTrace) {
      PostHogAnalytics.logTrackingError(
        'interaction capture',
        error,
        stackTrace,
      );
    });
  }

  String? _targetLabel(
    HitTestResult result,
    List<RenderSemanticsAnnotations> semanticTargets,
  ) {
    for (final target in semanticTargets) {
      final properties = target.properties;
      final label = properties.label?.trim();
      if (label != null && label.isNotEmpty) return label;
      final tooltip = properties.tooltip?.trim();
      if (tooltip != null && tooltip.isNotEmpty) return tooltip;
      if (properties.button == true && properties.textField != true) {
        final descendantText = _textWithin(target).firstOrNull;
        if (descendantText != null) return descendantText;
      }
    }

    for (final entry in result.path) {
      final target = entry.target;
      if (target is RenderParagraph) {
        final label = target.text.toPlainText().trim();
        if (label.isNotEmpty) return label;
      }
    }

    return null;
  }

  List<String> _textWithin(RenderObject renderObject) {
    final labels = <String>[];

    void visit(RenderObject current, {bool isRoot = false}) {
      if (!isRoot && current is RenderSemanticsAnnotations) return;
      if (current is RenderParagraph) {
        final text = current.text
            .toPlainText()
            .replaceAll(RegExp(r'\s+'), ' ')
            .trim();
        if (text.isNotEmpty && text.length <= 80) labels.add(text);
      }
      current.visitChildren((child) => visit(child));
    }

    visit(renderObject, isRoot: true);
    return labels;
  }

  String? _targetRole(SemanticsProperties? properties) {
    if (properties == null) return null;
    if (properties.button == true) return 'button';
    if (properties.textField == true) return 'text_field';
    if (properties.checked != null) return 'checkbox';
    if (properties.toggled != null) return 'switch';
    if (properties.selected != null) return 'selectable';
    final role = properties.role?.name;
    return role == null || role == 'none' ? null : role;
  }

  void _onPointerCancel(PointerCancelEvent event) {
    _pointerStarts.remove(event.pointer);
  }

  @override
  Widget build(BuildContext context) {
    return Listener(
      behavior: HitTestBehavior.translucent,
      onPointerDown: _onPointerDown,
      onPointerUp: _onPointerUp,
      onPointerCancel: _onPointerCancel,
      child: widget.child,
    );
  }
}

class _PointerStart {
  const _PointerStart({
    required this.position,
    required this.screenName,
    required this.screenPath,
  });

  final Offset position;
  final String screenName;
  final String screenPath;
}
