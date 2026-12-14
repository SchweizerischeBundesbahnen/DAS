import 'dart:math';

import 'package:app/pages/journey/journey_screen/widgets/chevron_animation_wrapper.dart';
import 'package:app/theme/das_text_styles.dart';
import 'package:app/theme/theme_util.dart';
import 'package:app/util/animation.dart';
import 'package:app/widgets/stickyheader/sticky_header.dart';
import 'package:app/widgets/table/das_table_cell.dart';
import 'package:app/widgets/table/das_table_cell_style.dart';
import 'package:app/widgets/table/das_table_column.dart';
import 'package:app/widgets/table/das_table_header_theme.dart';
import 'package:app/widgets/table/das_table_theme.dart';
import 'package:app/widgets/table/row/das_row_controller_wrapper.dart';
import 'package:app/widgets/table/row/das_table_row.dart';
import 'package:app/widgets/table/row/das_table_row_decoration.dart';
import 'package:app/widgets/table/scrollable_align.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sbb_design_system_mobile/sbb_design_system_mobile.dart';

/// [DASTable] provides a the basic structure for a train journey table.
///
/// The [columns] parameter must not be empty, and all rows must have the same number of cells as columns.
@immutable
class DASTable extends StatefulWidget {
  static const Key tableKey = Key('dasTable');
  static const Key rowKey = Key('dasTableRow');
  static const Key strikethroughRowKey = Key('strikethroughRow');
  static const Key columnHeaderKey = Key('dasTableColumnHeader');
  static const double headerRowHeight = 40.0;

  DASTable({
    required this.columns,
    super.key,
    this.rows = const [],
    ScrollController? scrollController,
    this.minBottomMargin = 128.0,
    this.bottomMarginAdjustment = 0,
    this.themeData,
    this.headerThemeData,
    this.alignToItem = true,
    this.addBottomSpacer = true,
    this.hasStickyRows = true,
  }) : assert(columns.isNotEmpty),
       scrollController = scrollController ?? ScrollController();

  /// List of rows to be displayed in the table.
  final List<DASTableRow> rows;

  /// List of columns defining the structure and heading of the table.
  final List<DASTableColumn> columns;

  /// Theme data used to style the table.
  final DASTableThemeData? themeData;

  /// Theme data used to style the header row of the table.
  final DASTableHeaderThemeData? headerThemeData;

  /// Scroll controller for managing scrollable content (rows) within the table.
  final ScrollController scrollController;

  /// The bottom margin to be applied at the end of the scrollable content of the table.
  final double minBottomMargin;

  /// bottom margin can be adjusted to handle sticky headers
  final double bottomMarginAdjustment;

  /// defines if the listview should always align the scroll position to an item after scrolling
  final bool alignToItem;

  /// If true, a bottom spacer is added to the table to ensure the last row can be scrolled to the top.
  final bool addBottomSpacer;

  /// If the table uses sticky rows this bool will activate the sticky widgets.
  final bool hasStickyRows;

  @override
  State<DASTable> createState() => _DASTableState();
}

class _DASTableState extends State<DASTable> {
  final _animatedListKey = GlobalKey<AnimatedListState>();
  static const _tableInsertRemoveAnimationDurationMs = 500;

  @override
  void didUpdateWidget(DASTable oldWidget) {
    super.didUpdateWidget(oldWidget);
    _updateItemCount(oldWidget);
    _calculateInsertAndRemoveAnimation(oldWidget);
  }

  void _updateItemCount(DASTable oldWidget) {
    final oldLength = oldWidget.rows.length;
    final newLength = widget.rows.length;
    final diff = (oldLength - newLength).abs();

    if (oldLength < newLength) {
      for (int i = 0; i < diff; i++) {
        _animatedListKey.currentState!.insertItem(oldLength + i, duration: Duration.zero);
      }
    } else if (oldLength > newLength) {
      for (int i = 0; i < diff; i++) {
        _animatedListKey.currentState!.removeItem(oldLength - i, (_, _) => SizedBox.shrink(), duration: Duration.zero);
      }
    }
  }

  void _calculateInsertAndRemoveAnimation(DASTable oldWidget) {
    if (oldWidget.rows.length != widget.rows.length) {
      // we only animate if the number of rows is the same (line foot notes moving)
      return;
    }

    for (int i = 0; i < oldWidget.rows.length && i < widget.rows.length; i++) {
      final oldRow = oldWidget.rows[i];
      if (oldRow.identifier != null && widget.rows[i].identifier != oldRow.identifier) {
        _animatedListKey.currentState!.removeItem(i, (_, animation) {
          return SizeTransition(
            sizeFactor: animation,
            child: _dataRow(i, rows: oldWidget.rows),
          );
        }, duration: Duration(milliseconds: _tableInsertRemoveAnimationDurationMs));
      }
    }

    for (int i = 0; i < widget.rows.length && i < oldWidget.rows.length; i++) {
      final newRow = widget.rows[i];
      if (newRow.identifier != null && oldWidget.rows[i].identifier != newRow.identifier) {
        _animatedListKey.currentState!.insertItem(
          i,
          duration: Duration(milliseconds: _tableInsertRemoveAnimationDurationMs),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final tableThemeData = widget.themeData ?? _defaultThemeData(context);
    return DASTableTheme(
      data: tableThemeData,
      child: DASTableHeaderTheme(
        data: widget.headerThemeData ?? _defaultHeaderThemeData(context),
        child: Container(
          decoration: BoxDecoration(
            color: tableThemeData.backgroundColor,
            borderRadius: tableThemeData.tableBorder?.borderRadius,
            border: BorderDirectional(
              top: tableThemeData.tableBorder?.top ?? BorderSide.none,
              start: tableThemeData.tableBorder?.left ?? BorderSide.none,
              end: tableThemeData.tableBorder?.right ?? BorderSide.none,
              bottom: tableThemeData.tableBorder?.bottom ?? BorderSide.none,
            ),
          ),
          child: Column(
            children: [
              _headerRow(),
              Expanded(child: widget.hasStickyRows ? _stickyHeaderList() : _animatedList()),
            ],
          ),
        ),
      ),
    );
  }

  Widget _stickyHeaderList() {
    return StickyHeader(
      footerBuilder: (context, index) => _footer(index),
      headerBuilder: (context, index) => ClipRect(child: _dataRow(index, isSticky: true)),
      scrollController: widget.scrollController,
      rows: widget.rows,
      child: _animatedList(),
    );
  }

  Container _footer(int index) {
    return Container(
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: SBBColors.black.withAlpha((255.0 * 0.2).round()),
            blurRadius: 5,
            offset: Offset(0, -5),
          ),
        ],
      ),
      child: ClipRect(
        child: _dataRow(index, isSticky: true),
      ),
    );
  }

  Widget _animatedList() {
    final list = KeyedSubtree(
      key: DASTable.tableKey,
      child: LayoutBuilder(
        builder: (context, constraints) {
          return AnimatedList(
            physics: ClampingScrollPhysics(),
            key: _animatedListKey,
            controller: widget.scrollController,
            initialItemCount: widget.rows.length + 1,
            itemBuilder: (context, index, animation) {
              if (index == widget.rows.length) return _bottomMargin(constraints);

              return SizeTransition(
                key: widget.rows[index].key,
                sizeFactor: animation,
                child: _dataRow(index),
              );
            },
          );
        },
      ),
    );

    return widget.alignToItem
        ? ScrollableAlign(scrollController: widget.scrollController, rows: widget.rows, child: list)
        : list;
  }

  Widget _bottomMargin(BoxConstraints constraints) {
    final bottomMargin = widget.addBottomSpacer ? constraints.maxHeight - widget.bottomMarginAdjustment : 0.0;
    return SizedBox(height: max(bottomMargin, widget.minBottomMargin));
  }

  DASTableThemeData _defaultThemeData(BuildContext context) {
    final isDarkTheme = ThemeUtil.isDarkMode(context);
    final borderColor = isDarkTheme ? SBBColors.iron : SBBColors.cloud;
    return DASTableThemeData(
      backgroundColor: isDarkTheme ? SBBColors.charcoal : SBBColors.white,
      dataCellStyle: DASTableCellStyle(
        foregroundColor: isDarkTheme ? SBBColors.white : SBBColors.black,
        secondaryForegroundColor: ThemeUtil.getIconSecondaryColor(context),
        textStyle: context.textStyles.romanStyle.large,
      ),
      tableBorder: TableBorder(
        horizontalInside: BorderSide(width: 1, color: borderColor),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(SBBSpacing.medium),
          topRight: Radius.circular(SBBSpacing.medium),
        ),
      ),
    );
  }

  DASTableHeaderThemeData _defaultHeaderThemeData(BuildContext context) {
    final borderColor = ThemeUtil.getColor(context, SBBColors.cloud, SBBColors.iron);
    return DASTableHeaderThemeData(
      textStyle: context.textStyles.lightStyle.small,
      border: Border(bottom: BorderSide(width: 2, color: borderColor)),
    );
  }

  Widget _headerRow() {
    return _FixedHeightRow(
      height: DASTable.headerRowHeight,
      children: widget.columns.map((column) => _headerCell(column)).toList(),
    );
  }

  Widget _headerCell(DASTableColumn column) {
    return Builder(
      builder: (context) {
        final headerThemeData = DASTableHeaderTheme.of(context)?.data;
        final foregroundColor = headerThemeData?.foregroundColor;
        final textStyle = DefaultTextStyle.of(context).style.merge(headerThemeData?.textStyle);
        final headerCell = KeyedSubtree(
          key: DASTable.columnHeaderKey,
          child: _TableCellWrapper(
            expanded: column.expanded,
            width: column.width,
            child: Container(
              key: column.headerKey,
              decoration: BoxDecoration(
                border: headerThemeData?.border ?? column.decoration?.border,
                color: headerThemeData?.backgroundColor,
              ),
              padding: column.padding,
              child: column.child == null
                  ? SizedBox.shrink()
                  : DefaultTextStyle(
                      style: textStyle.copyWith(color: foregroundColor),
                      maxLines: 1,
                      softWrap: false,
                      overflow: .ellipsis,
                      child: IconTheme.merge(
                        data: IconThemeData(color: foregroundColor),
                        child: column.alignment != null
                            ? Align(alignment: column.alignment!, child: column.child)
                            : column.child!,
                      ),
                    ),
            ),
          ),
        );
        return column.onTap != null
            ? GestureDetector(
                onTap: column.onTap,
                child: headerCell,
              )
            : headerCell;
      },
    );
  }

  Widget _dataRow(int idx, {bool isSticky = false, List<DASTableRow>? rows}) {
    final row = rows != null ? rows[idx] : widget.rows[idx];
    if (row is! DASTableCellRow) {
      return KeyedSubtree(key: DASTable.rowKey, child: (row as DASTableWidgetRow).widget);
    }
    return _CellRow(
      rowIndex: idx,
      row: row,
      rowCount: (rows ?? widget.rows).length,
      columns: widget.columns,
      isSticky: isSticky,
    );
  }
}

class _FixedHeightRow extends StatelessWidget {
  const _FixedHeightRow({required this.height, required this.children, this.markAsDeleted = false});

  final double height;
  final List<Widget> children;
  final bool markAsDeleted;

  @override
  Widget build(BuildContext context) {
    return Stack(
      key: DASTable.rowKey,
      children: [
        SizedBox(
          height: height,
          child: Row(
            crossAxisAlignment: .stretch,
            children: children,
          ),
        ),
        if (markAsDeleted)
          Positioned.fill(
            key: DASTable.strikethroughRowKey,
            child: DottedBorder(
              options: RectDottedBorderOptions(
                dashPattern: [12, 8],
                strokeWidth: 2,
                color: ThemeUtil.getColor(context, SBBColors.graphite, SBBColors.smoke),
                padding: .zero,
                strokeCap: .square,
              ),
              child: Container(
                color: ThemeUtil.getDASTableColor(context).withAlpha((255.0 * 0.5).round()),
                width: double.infinity,
                height: double.infinity,
                child: CustomPaint(
                  painter: _StrikethroughPainter(ThemeUtil.getColor(context, SBBColors.granite, SBBColors.graphite)),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _StrikethroughPainter(final Color color) extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1.0;

    final y = size.height / 2;
    canvas.drawLine(Offset(SBBSpacing.xxSmall, y), Offset(size.width - SBBSpacing.xxSmall, y), paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}

/// A wrapper for table cells that allows for optional width and expansion.
class _TableCellWrapper extends StatelessWidget {
  const _TableCellWrapper({required this.child, this.width, this.expanded = false});

  /// The fixed width for the cell.
  final double? width;

  /// If true, the cell is wrapped with a Expanded widget.
  final bool expanded;

  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (expanded) {
      return Expanded(child: child);
    } else if (width != null) {
      return SizedBox(width: width, child: child);
    } else {
      return child;
    }
  }
}

class _CellRow extends StatefulWidget {
  const _CellRow({
    required this.rowIndex,
    required this.rowCount,
    required this.row,
    required this.columns,
    this.isSticky = false,
  });

  final int rowIndex;
  final int rowCount;
  final DASTableCellRow row;
  final List<DASTableColumn> columns;
  final bool isSticky;

  @override
  State<_CellRow> createState() => _CellRowState();
}

class _CellRowState extends State<_CellRow> {
  bool dragEndedAboveThreshold = false;
  bool thresholdReachedOnce = false;
  bool isDragging = false;
  AnimationController? _chevronAnimationController;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final newAnimationController = ChevronAnimationWrapper.of(context)?.animationController;
    if (_chevronAnimationController == newAnimationController) return;

    _chevronAnimationController?.removeStatusListener(_chevronAnimationStatusListener);
    _chevronAnimationController = newAnimationController;
    _chevronAnimationController?.addStatusListener(_chevronAnimationStatusListener);
  }

  void _chevronAnimationStatusListener(AnimationStatus _) {
    if (!mounted) return;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final foreground = GestureDetector(
      onTap: widget.row.onTap,
      onDoubleTap: widget.row.onDoubleTap,
      child: DASRowControllerWrapper(
        isAlwaysSticky: widget.isSticky,
        rowKey: widget.row.key,
        child: _FixedHeightRow(
          height: widget.row.height,
          markAsDeleted: widget.row.markAsDeleted,
          children: List.generate(widget.columns.length, (index) {
            final column = widget.columns[index];
            final cell = widget.row.cells[column.id] ?? DASTableCell.empty();
            return _dataCell(cell, column, widget.row, _cellPositionInTable(cellIndex: index));
          }),
        ),
      ),
    );

    if (widget.row.onStartToEndDragReached == null) return foreground;

    return Dismissible(
      movementDuration: DASAnimation.mediumDuration,
      confirmDismiss: (_) => Future.value(false),
      direction: DismissDirection.startToEnd,
      dismissThresholds: {DismissDirection.startToEnd: 1.0},
      onUpdate: (update) {
        final isAboveThreshold = update.progress > 0.2;
        if (isAboveThreshold != dragEndedAboveThreshold && isDragging) {
          setState(() {
            dragEndedAboveThreshold = isAboveThreshold;
            if (!thresholdReachedOnce && isAboveThreshold) {
              thresholdReachedOnce = true;
            }
          });
        }
        if (update.progress == 0) {
          if (dragEndedAboveThreshold) widget.row.onStartToEndDragReached?.call();
          setState(() {
            thresholdReachedOnce = false;
            dragEndedAboveThreshold = false;
          });
        }
      },
      behavior: HitTestBehavior.translucent,
      resizeDuration: Duration.zero,
      background: widget.row.draggableBackgroundBuilder?.call(context, thresholdReachedOnce),
      key: ValueKey('Dismissible ${widget.row.key}'),
      child: Listener(
        onPointerDown: (_) => _updateIsDragging(true),
        onPointerUp: (_) => _updateIsDragging(false),
        child: foreground,
      ),
    );
  }

  Widget _dataCell(
    DASTableCell cell,
    DASTableColumn column,
    DASTableCellRow row,
    Alignment cellPositionInTable,
  ) {
    return Builder(
      builder: (context) {
        final tableThemeData = DASTableTheme.of(context)?.data;
        final effectiveAlignment = cell.alignment ?? column.alignment;
        Border? effectiveBorder;

        // markAsDeleted border is painted stacked on top of row
        if (!row.markAsDeleted) {
          final themeBorder = tableThemeData?.tableBorder?.toBorder(cellPositionInTable: cellPositionInTable);
          final columnBorder = column.decoration?.toBorder(cellPositionInTable: cellPositionInTable);
          final rowBorder = row.decoration?.toBorder(cellPositionInTable: cellPositionInTable);
          final cellBorder = cell.decoration?.border;

          // more specific overrides less specific
          effectiveBorder = themeBorder;
          if (columnBorder != null) effectiveBorder = columnBorder.override(effectiveBorder);
          if (rowBorder != null) effectiveBorder = rowBorder.override(effectiveBorder);
          if (cellBorder != null) effectiveBorder = cellBorder.override(effectiveBorder);
        }
        final cellStyle = _resolveCellStyle(context, cell, column, row, tableThemeData);

        return _TableCellWrapper(
          expanded: column.expanded,
          width: column.width,
          child: InkWell(
            onTap: cell.onTap,
            child: Container(
              decoration: BoxDecoration(
                border: effectiveBorder,
                color: cellStyle.backgroundColor,
              ),
              padding: _adjustPaddingToBorder(
                _limitTopPadding(cell.padding ?? column.padding ?? .all(SBBSpacing.xSmall), row.maxCellTopPadding),
                effectiveBorder,
              ),
              clipBehavior: cell.clipBehavior,
              child: cellStyle.apply(
                child: effectiveAlignment != null
                    ? Align(alignment: effectiveAlignment, child: cell.child)
                    : cell.child,
              ),
            ),
          ),
        );
      },
    );
  }

  /// Resolves the style of a cell from the least to the most specific level: theme, column, row and cell.
  ///
  /// A more specific level always overrides a less specific one.
  DASTableCellStyle _resolveCellStyle(
    BuildContext context,
    DASTableCell cell,
    DASTableColumn column,
    DASTableCellRow row,
    DASTableThemeData? tableThemeData,
  ) {
    return DASTableCellStyle(textStyle: DefaultTextStyle.of(context).style)
        .merge(tableThemeData?.dataCellStyle)
        .merge(column.style)
        .merge(_effectiveRowStyle(row))
        .merge(cell.style);
  }

  DASTableCellStyle? _effectiveRowStyle(DASTableCellRow row) {
    final chevronAnimationColor = row.decoration?.chevronAnimationColor;
    if (_chevronAnimationController?.isAnimating == true && chevronAnimationColor != null) {
      return (row.style ?? DASTableCellStyle()).copyWith(backgroundColor: chevronAnimationColor);
    }
    return row.style;
  }

  EdgeInsets _limitTopPadding(EdgeInsets padding, double? maxTopPadding) {
    if (maxTopPadding == null || padding.top <= maxTopPadding) return padding;
    return padding.copyWith(top: maxTopPadding);
  }

  EdgeInsets? _adjustPaddingToBorder(EdgeInsets? padding, BoxBorder? border) {
    if (padding == null || border == null) {
      return padding;
    }

    final borderSideStart = border is BorderDirectional ? border.start : (border as Border).left;
    final borderSideEnd = border is BorderDirectional ? border.end : (border as Border).right;

    return .fromLTRB(
      max(padding.left - borderSideStart.width, 0),
      max(padding.top - border.top.width, 0),
      max(padding.right - borderSideEnd.width, 0),
      max(padding.bottom - border.bottom.width, 0),
    );
  }

  /// Returns the relative position of a cell in the DASTable for both x and y coordinates normalized to [-1, 1].
  ///
  /// This means that for a table with three columns and rows, the 'middle' cell in
  /// the second row and the second column will return (0, 0).
  ///
  /// This calculation allows drawing borders depending on where the cell in the table is.
  Alignment _cellPositionInTable({required int cellIndex}) {
    final columnCount = widget.columns.length;
    final rowCount = widget.rowCount;
    if (columnCount <= 1 && rowCount <= 1) return Alignment.center;
    final double x;
    if (columnCount <= 1) {
      x = 0.0;
    } else {
      x = (cellIndex / (columnCount - 1)) * 2 - 1;
    }
    final double y;
    if (rowCount <= 1) {
      y = 0.0;
    } else {
      y = (widget.rowIndex / (rowCount - 1)) * 2 - 1;
    }
    return Alignment(x, y);
  }

  void _updateIsDragging(bool value) {
    if (mounted) {
      setState(() => isDragging = value);
    }
  }

  @override
  void dispose() {
    _chevronAnimationController?.removeStatusListener(_chevronAnimationStatusListener);
    super.dispose();
  }
}

extension _TableBorderExtension on TableBorder {
  Border toBorder({required Alignment cellPositionInTable}) {
    return Border(
      bottom: horizontalInside,
      right: cellPositionInTable.x != 1 ? verticalInside : BorderSide.none,
    );
  }
}

extension _ColumnDecorationExtension on DASTableColumnDecoration {
  Border? toBorder({required Alignment cellPositionInTable}) {
    return border?.copyWith(
      top: cellPositionInTable.y == -1 ? border?.top : BorderSide.none,
      bottom: cellPositionInTable.y == 1 ? border?.bottom : BorderSide.none,
    );
  }
}

extension _RowDecorationExtension on DASTableRowDecoration {
  Border? toBorder({required Alignment cellPositionInTable}) {
    return border?.copyWith(
      left: cellPositionInTable.x == -1 ? border?.left : BorderSide.none,
      right: cellPositionInTable.x == 1 ? border?.right : BorderSide.none,
    );
  }
}

extension _BorderExtension on Border {
  Border copyWith({
    BorderSide? top,
    BorderSide? right,
    BorderSide? left,
    BorderSide? bottom,
  }) {
    return Border(
      top: top ?? this.top,
      right: right ?? this.right,
      left: left ?? this.left,
      bottom: bottom ?? this.bottom,
    );
  }

  Border override(Border? other) {
    if (other == null) return this;
    return other.copyWith(
      left: left != BorderSide.none ? left : null,
      top: top != BorderSide.none ? top : null,
      right: right != BorderSide.none ? right : null,
      bottom: bottom != BorderSide.none ? bottom : null,
    );
  }
}
