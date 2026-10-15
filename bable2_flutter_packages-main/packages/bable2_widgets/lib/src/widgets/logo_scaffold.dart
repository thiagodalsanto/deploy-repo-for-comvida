import 'package:flutter/material.dart';

class LogoScaffold extends StatelessWidget {
  const LogoScaffold({
    super.key,
    this.appLogo,
    this.title,
    this.body,
    this.bottomBarButtons,
    this.bottomBarAlignment = MainAxisAlignment.spaceBetween,
  });

  final Widget? appLogo;
  final Widget? body;
  final MainAxisAlignment bottomBarAlignment;
  final List<Widget>? bottomBarButtons;
  final String? title;

  @override
  Widget build(BuildContext context) {
    final padding = MediaQuery.of(context).padding;
    final theme = Theme.of(context);

    return Scaffold(
      bottomNavigationBar: bottomBarButtons != null
          ? Padding(
              padding: EdgeInsets.only(top: 8, bottom: padding.bottom + 8, left: 16, right: 16),
              child: Row(mainAxisAlignment: bottomBarAlignment, children: bottomBarButtons!),
            )
          : null,
      body: SafeArea(
        minimum: const EdgeInsets.symmetric(horizontal: 16),
        child: Center(
          child: SingleChildScrollView(
            physics: const ClampingScrollPhysics(),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 32),
                if (appLogo != null) ...[
                  Padding(padding: const EdgeInsets.symmetric(horizontal: 48), child: appLogo),
                  const SizedBox(height: 32),
                ],
                if (title != null) ...[
                  Text(
                    title!,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.headlineLarge?.apply(color: theme.colorScheme.onBackground),
                  ),
                  const SizedBox(height: 32),
                ],
                if (body != null) body!,
              ],
            ),
          ),
        ),
      ),
    );
  }
}
