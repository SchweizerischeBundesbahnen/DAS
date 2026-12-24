import 'dart:math';

import 'package:app/util/widget_util.dart';
import 'package:app/widgets/stickyheader/sticky_level.dart';
import 'package:app/widgets/table/row/das_table_row_builder.dart';
import 'package:collection/collection.dart';
import 'package:material_ui/material_ui.dart';

class StickyWidgetController({
  required final GlobalKey stickyHeaderKey,
  required final ScrollController scrollController,
  required var List<DASTableRowBuilder> _rows,
}) with ChangeNotifier {
  this {
    scrollController.addListener(scrollListener);
    _initialize();
  }

  bool _recalculating = false;

  Map<StickyLevel, double> headerOffsets = {.first: 0.0, .second: 0.0};
  Map<StickyLevel, int> headerIndexes = {.first: -1, .second: -1};

  var footerIndex = -1;

  var _firstRowBelowHeadersIndex = -1;

  bool get isRecalculating => _recalculating;

  void _initialize() {
    _recalculating = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      scrollListener();
    });
  }

  void updateRowData(List<DASTableRowBuilder> rows) {
    _rows = rows;
    _initialize();
  }

  void scrollListener() {
    final firstVisibleIndex = _findFirstVisibleRowIndex();
    if (firstVisibleIndex == -1) {
      _recalculating = true;
      return;
    }

    final stateBefore = _state;
    final wasRecalculating = _recalculating;

    headerIndexes = {.first: -1, .second: -1};
    footerIndex = -1;

    if (scrollController.positions.isNotEmpty) {
      _calculateHeaders(firstVisibleIndex);
      _calculateHeaderOffsets();
      footerIndex = _calculateFooter(headerIndexes[StickyLevel.first]! + 1);
    }
    _firstRowBelowHeadersIndex = _findFirstRowBelowHeaders(firstVisibleIndex);

    _recalculating = false;
    if (wasRecalculating || _state != stateBefore) notifyListeners();
  }

  /// Everything the sticky widgets and DASRowControllers depend on.
  Object get _state => (
    headerIndexes[StickyLevel.first],
    headerIndexes[StickyLevel.second],
    headerOffsets[StickyLevel.first],
    headerOffsets[StickyLevel.second],
    footerIndex,
    _firstRowBelowHeadersIndex,
  );

  /// First row not covered by the sticky headers (see DASRowController._stickyListener).
  int _findFirstRowBelowHeaders(int startIndex) {
    final stickyOffset = stickyHeaderOffset()!;
    final stickyHeights = headerIndexes.values.map(widgetHeight).sum;
    for (int i = startIndex; i < _rows.length; i++) {
      final offset = WidgetUtil.findOffsetOfKey(_rows[i].key);
      if (offset != null && offset.dy - stickyOffset.dy > stickyHeights) return i;
    }
    return -1;
  }

  Offset? stickyHeaderOffset() {
    return WidgetUtil.findOffsetOfKey(stickyHeaderKey);
  }

  double _actualRowHeight(DASTableRowBuilder row) {
    final renderObject = row.key.currentContext?.findRenderObject() as RenderBox?;
    return renderObject?.size.height ?? row.height;
  }

  int _findFirstVisibleRowIndex() {
    final stickyOffset = stickyHeaderOffset();
    if (stickyOffset == null) return -1;

    for (int i = 0; i < _rows.length; i++) {
      final row = _rows[i];
      final renderObject = row.key.currentContext?.findRenderObject() as RenderBox?;
      if (renderObject != null) {
        final offset = renderObject.localToGlobal(Offset.zero) - stickyOffset;
        if (offset.dy + _actualRowHeight(row) > 0) {
          return i;
        }
      }
    }
    return -1;
  }

  void _calculateHeaders(int startIndex) {
    for (int i = startIndex; i >= 0; i--) {
      final stickyLevel = _rows[i].stickyLevel;
      if (stickyLevel == .first) {
        headerIndexes[stickyLevel] = i;
        break;
      }
    }

    final firstHeaderIndex = headerIndexes[StickyLevel.first]!;
    if (firstHeaderIndex != -1) {
      for (int i = startIndex + 1; i >= firstHeaderIndex; i--) {
        if (i < _rows.length) {
          final stickyLevel = _rows[i].stickyLevel;
          if (stickyLevel == .second) {
            headerIndexes[stickyLevel] = i;
            break;
          }
        }
      }
    }
  }

  void _calculateHeaderOffsets() {
    final firstHeaderHeight = headerIndexes[StickyLevel.first] != -1
        ? _actualRowHeight(_rows[headerIndexes[StickyLevel.first]!])
        : 0.0;

    headerOffsets = {
      .first: _calculateHeaderOffset(headerIndexes[StickyLevel.first]!, .first, 0.0),
      .second: _calculateHeaderOffset(headerIndexes[StickyLevel.second]!, .second, firstHeaderHeight),
    };
  }

  double _calculateHeaderOffset(int headerIndex, StickyLevel stickyLevel, double additionalHeaderHeight) {
    final stickyOffset = stickyHeaderOffset();
    if (stickyOffset == null) return 0.0;

    final nextStickyIndex = _findNextStickyBelowLevel(headerIndex + 1, stickyLevel);
    if (headerIndex != -1 && nextStickyIndex != -1) {
      final offset = WidgetUtil.findOffsetOfKey(_rows[nextStickyIndex].key);
      if (offset != null) {
        final localOffset = offset - stickyOffset;
        return min(0.0, localOffset.dy - _actualRowHeight(_rows[headerIndex]) - additionalHeaderHeight);
      }
    }

    return 0.0;
  }

  int _calculateFooter(int startIndex) {
    var stickyFooterIndex = _findNextStickyBelowLevel(startIndex, .first);

    if (stickyFooterIndex != -1) {
      final stickyOffset = stickyHeaderOffset();
      final offset = WidgetUtil.findOffsetOfKey(_rows[stickyFooterIndex].key);
      if (offset != null &&
          (offset - stickyOffset!).dy + _actualRowHeight(_rows[stickyFooterIndex]) <
              scrollController.position.viewportDimension) {
        // Footer is already on screen
        stickyFooterIndex = -1;
      }
    }
    return stickyFooterIndex;
  }

  int _findNextStickyBelowLevel(int startIndex, StickyLevel stickyLevel) {
    for (int i = startIndex; i < _rows.length; i++) {
      if (_rows[i].stickyLevel != .none && _rows[i].stickyLevel.index <= stickyLevel.index) return i;
    }
    return -1;
  }

  double widgetHeight(int index) {
    if (index < 0 || index >= _rows.length) return 0.0;
    return _actualRowHeight(_rows[index]);
  }

  @override
  void dispose() {
    scrollController.removeListener(scrollListener);
    super.dispose();
  }
}
