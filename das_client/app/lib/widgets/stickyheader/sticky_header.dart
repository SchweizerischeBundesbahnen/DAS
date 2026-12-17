// Copyright (c) 2022, crasowas.
//
// Use of this source code is governed by a MIT-style license
// that can be found in the LICENSE file or at
// https://opensource.org/licenses/MIT.

import 'package:app/widgets/stickyheader/sticky_widget.dart';
import 'package:app/widgets/stickyheader/sticky_widget_controller.dart';
import 'package:app/widgets/table/row/das_table_row_builder.dart';
import 'package:material_ui/material_ui.dart';

typedef StickyWidgetBuilder = Widget Function(BuildContext context, int index);

class StickyHeader extends StatefulWidget {
  static const Key headerKey = Key('StickyHeaderHeader');

  final ScrollController scrollController;
  final StickyWidgetBuilder headerBuilder;
  final StickyWidgetBuilder? footerBuilder;
  final List<DASTableRowBuilder> rows;
  final Widget child;

  const StickyHeader({
    required this.headerBuilder,
    required this.child,
    required this.scrollController,
    required this.rows,
    this.footerBuilder,
    super.key,
  });

  @override
  State<StickyHeader> createState() => StickyHeaderState();

  static StickyHeaderState? of(BuildContext context) {
    return context.findAncestorStateOfType<StickyHeaderState>();
  }
}

class StickyHeaderState extends State<StickyHeader> {
  late StickyWidgetController controller;
  final GlobalKey key = GlobalKey();

  @override
  void initState() {
    super.initState();
    controller = StickyWidgetController(
      stickyHeaderKey: key,
      scrollController: widget.scrollController,
      rows: widget.rows,
    );
  }

  @override
  void didUpdateWidget(covariant StickyHeader oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!_rowsEqual(oldWidget.rows, widget.rows)) {
      controller.updateRowData(widget.rows);
    }
  }

  bool _rowsEqual(List<DASTableRowBuilder> oldRows, List<DASTableRowBuilder> newRows) {
    if (oldRows.length != newRows.length) return false;
    for (int i = 0; i < oldRows.length; i++) {
      if (oldRows[i].key != newRows[i].key || oldRows[i].height != newRows[i].height) return false;
    }
    return true;
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      key: key,
      clipBehavior: .hardEdge,
      children: [
        NotificationListener<ScrollEndNotification>(
          onNotification: (_) {
            WidgetsBinding.instance.addPostFrameCallback((_) => controller.scrollListener());
            return false;
          },
          child: widget.child,
        ),
        StickyWidget(
          key: StickyHeader.headerKey,
          controller: controller,
          widgetBuilder: widget.headerBuilder,
        ),
        if (widget.footerBuilder != null)
          StickyWidget(
            controller: controller,
            widgetBuilder: widget.footerBuilder!,
            isHeader: false,
          ),
      ],
    );
  }
}
