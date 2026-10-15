import 'package:flutter/material.dart';

class HeaderText extends StatelessWidget {
  const HeaderText({
    required this.title,
    super.key,
    this.color,
  });

  final String title;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(32),
      child: IntrinsicHeight(
        child: Row(
          children: <Widget>[
            ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 50),
              child: VerticalDivider(
                color:
                    color ?? Theme.of(context).colorScheme.secondaryContainer,
                width: 8,
                thickness: 8,
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(left: 16),
                child: Text(
                  title,
                  style: Theme.of(context).textTheme.headlineLarge,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
