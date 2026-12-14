import 'package:app/widgets/stickyheader/sticky_level.dart';
import 'package:app/widgets/table/das_table_cell.dart';
import 'package:app/widgets/table/das_table_cell_style.dart';
import 'package:app/widgets/table/row/das_table_row_decoration.dart';
import 'package:material_ui/material_ui.dart';

/// Represents a row in the [DASTable].
sealed class DASTableRow {
  const DASTableRow({
    required this.height,
    required this.key,
    required this.rowIndex,
    this.stickyLevel = .none,
    this.identifier,
  });

  final GlobalKey key;

  final double height;

  final StickyLevel stickyLevel;

  final String? identifier;

  final int rowIndex;
}

/// Represents a row in the [DASTable] containing cells.
@immutable
class DASTableCellRow extends DASTableRow {
  const DASTableCellRow({
    required this.cells,
    required super.height,
    required super.key,
    required super.rowIndex,
    this.style,
    this.decoration,
    this.onTap,
    this.onDoubleTap,
    this.onStartToEndDragReached,
    this.draggableBackgroundBuilder,
    super.stickyLevel,
    super.identifier,
    this.markAsDeleted = false,
    this.maxCellTopPadding,
  });

  final Map<int, DASTableCell> cells;

  /// Limits the top padding of all cells of this row, e.g. to fit bigger texts into the fixed [height].
  final double? maxCellTopPadding;

  /// The style of the cells of this row.
  ///
  /// Overrides the styles of the columns and theme and is overridden by cell styles.
  final DASTableCellStyle? style;

  /// The decoration for the specific row.
  ///
  /// Decorations from this will try to merge with column or Table wide decorations or override them.
  ///
  /// This will be overridden or merged where possible by specific cell decorations.
  final DASTableRowDecoration? decoration;

  final VoidCallback? onTap;

  final VoidCallback? onDoubleTap;

  /// The callback that is invoked if the user drags the row over a certain extent.
  final VoidCallback? onStartToEndDragReached;

  /// If [onStartToEndDragReached] is non null, this will be used to build the background of the row.
  ///
  /// The bool indicates whether the target was reached during drag movement.
  final Widget Function(BuildContext, bool)? draggableBackgroundBuilder;

  /// Whether to draw a strikethrough line and border over the row.
  final bool markAsDeleted;
}

class DASTableWidgetRow extends DASTableRow {
  const DASTableWidgetRow({
    required this.widget,
    required super.height,
    required super.key,
    required super.rowIndex,
    super.stickyLevel,
    super.identifier,
  });

  final Widget widget;
}
