// providers/language_provider.dart
import 'package:flutter/material.dart';

class LanguageProvider extends InheritedWidget {
  final bool isEnglish;
  final Function(bool) onLanguageChange;

  const LanguageProvider({
    super.key,
    required this.isEnglish,
    required this.onLanguageChange,
    required super.child,
  });

  static LanguageProvider? of(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<LanguageProvider>();
  }

  @override
  bool updateShouldNotify(LanguageProvider oldWidget) {
    return isEnglish != oldWidget.isEnglish;
  }
}
