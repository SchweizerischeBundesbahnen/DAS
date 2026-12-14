import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Ensures all text styles are resolved for the user selected font size via `context.textStyles`.
///
/// Static SBB text styles do not change with the font size setting.
void main() {
  const allowedFiles = {
    // defines the font size dependent text styles
    'lib/theme/das_text_styles.dart',
    // custom font size bound to the bracket station width
    'lib/pages/journey/journey_screen/widgets/table/cells/bracket_station_cell_body.dart',
  };

  final staticUsage = RegExp(r'\bsbbTextStyle\b|\bSBBTextStyles\.');

  test('sbbTextStyle_whenUsedInAppSources_thenOnlyInAllowedFiles', () {
    // GIVEN
    final dartFiles = Directory('lib')
        .listSync(recursive: true)
        .whereType<File>()
        .where((file) => file.path.endsWith('.dart'))
        .where((file) => !file.path.contains('/gen/'));

    // WHEN
    final violations = <String>[];
    for (final file in dartFiles) {
      final path = file.path.replaceAll(r'\', '/');
      if (allowedFiles.contains(path)) continue;

      final lines = file.readAsLinesSync();
      for (var i = 0; i < lines.length; i++) {
        final line = lines[i];
        if (line.trimLeft().startsWith('//')) continue;
        if (staticUsage.hasMatch(line)) violations.add('$path:${i + 1}: ${line.trim()}');
      }
    }

    // THEN
    expect(
      violations,
      isEmpty,
      reason:
          'Use context.textStyles (DASTextStyles) instead of sbbTextStyle or SBBTextStyles:\n${violations.join('\n')}',
    );
  });
}
