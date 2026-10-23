import 'package:flutter/material.dart';

/// Remove o destaque cinza escuro dos dropdowns (o "quadrado" de
/// foco/selecao), que o Flutter pinta a partir de [ThemeData.focusColor]:
/// banda do item selecionado no menu e o fill do InputDecorator focado.
///
/// A visibilidade de foco continua indicada pela borda/label do
/// InputDecorator, sem o retangulo cinza por cima.
class DropdownNoHighlightTheme extends StatelessWidget {
  const DropdownNoHighlightTheme({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: Theme.of(context).copyWith(focusColor: Colors.transparent),
      child: child,
    );
  }
}
