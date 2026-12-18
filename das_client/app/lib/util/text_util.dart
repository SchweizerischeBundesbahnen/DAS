import 'package:flutter/gestures.dart';
import 'package:material_ui/material_ui.dart';
import 'package:logging/logging.dart';
import 'package:sbb_design_system_mobile/sbb_design_system_mobile.dart';

final _log = Logger('TextUtil');

class TextUtil._() {
  static TextSpan parseHtmlTextWithMarkdownLinks(
    String text,
    TextStyle baseTextStyle, {
    void Function(String url)? onLinkTap,
  }) {
    return _parseHtmlTextTagsWithMarkdownLinks(
      balanceHtmlTags(replaceHtmlLineBreaks(text)),
      baseTextStyle,
      onLinkTap: onLinkTap,
    );
  }

  static String replaceHtmlLineBreaks(String text) {
    return text.replaceAll(RegExp(r'<br\s*/?>'), '\n');
  }

  static bool hasTextOverflow(
    String text,
    double maxWidth,
    TextStyle style, {
    TextScaler textScaler = TextScaler.noScaling,
    int maxLines = 1,
  }) {
    final TextPainter textPainter = TextPainter(
      text: TextSpan(text: text, style: style),
      maxLines: maxLines,
      textDirection: .ltr,
      textScaler: textScaler,
    )..layout(minWidth: 0, maxWidth: maxWidth);
    final didExceedMaxLines = textPainter.didExceedMaxLines;
    textPainter.dispose();
    return didExceedMaxLines;
  }

  /// Lays out [text] with a temporary [TextPainter] and returns its height. The painter is disposed afterwards.
  static double measureTextHeight(InlineSpan text, {required double maxWidth, int? maxLines}) {
    final textPainter = TextPainter(text: text, textDirection: .ltr, maxLines: maxLines)..layout(maxWidth: maxWidth);
    final height = textPainter.height;
    textPainter.dispose();
    return height;
  }

  static String balanceHtmlTags(String text) {
    final openTags = <String>[];
    final regex = RegExp(r'<(/?)(\w+)>', caseSensitive: false);

    // Find all opening and closing tags
    for (final match in regex.allMatches(text)) {
      final tagName = match.group(2)!.toLowerCase();
      if (match.group(1) == '/') {
        if (openTags.isNotEmpty && openTags.last == tagName) {
          openTags.removeLast();
        }
      } else {
        openTags.add(tagName);
      }
    }

    // Close any remaining open tags
    while (openTags.isNotEmpty) {
      text += '</${openTags.removeLast()}>';
    }

    return text;
  }

  /// Joins non-empty lines with [delimiter], ignoring empty lines.
  static String replaceLineBreaks(String input, {String delimiter = '; '}) {
    final pattern = RegExp(r'(\r\n|\r|\n|<br\s*/?>)', multiLine: true);
    return input.split(pattern).map((line) => line.trim()).where((line) => line.isNotEmpty).join(delimiter);
  }

  static TextSpan _parseHtmlTextTagsWithMarkdownLinks(
    String text,
    TextStyle baseTextStyle, {
    void Function(String url)? onLinkTap,
  }) {
    final regex = RegExp(r'<(b|i)>(.*?)<\/\1>|\[([^\]]+)\]\(([^\s)]+)\)', caseSensitive: false);

    final spans = <TextSpan>[];
    int lastMatchEnd = 0;

    regex.allMatches(text).forEach((match) {
      if (match.start > lastMatchEnd) {
        spans.add(TextSpan(text: text.substring(lastMatchEnd, match.start), style: baseTextStyle));
      }

      final tag = match.group(1);
      if (tag != null) {
        final content = match.group(2)!;
        if (tag.toLowerCase() == 'b') {
          spans.add(
            _parseHtmlTextTagsWithMarkdownLinks(
              content,
              baseTextStyle.boldStyle,
              onLinkTap: onLinkTap,
            ),
          );
        } else if (tag.toLowerCase() == 'i') {
          spans.add(
            _parseHtmlTextTagsWithMarkdownLinks(
              content,
              baseTextStyle.italic,
              onLinkTap: onLinkTap,
            ),
          );
        }
      } else {
        final linkLabel = match.group(3)!;
        final url = match.group(4)!;
        spans.add(
          TextSpan(
            text: linkLabel,
            style: baseTextStyle.copyWith(decoration: TextDecoration.underline),
            recognizer: (TapGestureRecognizer()
              ..onTap = () {
                if (onLinkTap != null) {
                  onLinkTap(url);
                } else {
                  _log.warning('No onLinkTap callback provided for url ($url) in text $text');
                }
              }),
          ),
        );
      }

      lastMatchEnd = match.end;
    });

    if (lastMatchEnd < text.length) {
      spans.add(TextSpan(text: text.substring(lastMatchEnd), style: baseTextStyle));
    }

    return TextSpan(children: spans);
  }
}
