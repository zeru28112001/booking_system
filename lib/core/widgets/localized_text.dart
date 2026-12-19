import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../localization/app_language_provider.dart';

/// A [Text] widget whose data is translated through [AppLanguageProvider].
///
/// Falls back to the supplied English text when no Myanmar translation exists,
/// so it is safe to use while translations are added incrementally.
class LocalizedText extends StatelessWidget {
  const LocalizedText(
    this.text, {
    super.key,
    this.style,
    this.textAlign,
    this.maxLines,
    this.overflow,
    this.softWrap,
    this.textScaler,
    this.semanticsLabel,
  });

  final String text;
  final TextStyle? style;
  final TextAlign? textAlign;
  final int? maxLines;
  final TextOverflow? overflow;
  final bool? softWrap;
  final TextScaler? textScaler;
  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) {
    final translated = context.watch<AppLanguageProvider>().translateText(text);
    return Text(
      translated,
      style: style,
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
      softWrap: softWrap,
      textScaler: textScaler,
      semanticsLabel: semanticsLabel,
    );
  }
}
