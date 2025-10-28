import 'package:flutter/material.dart';

import 'listing_cell.dart';

class ListingRow {
  List<ListingCell> cells;
  final Widget? contextMenu;
  final GestureTapCallback? onTap;
  final Color? color;
  ListingRow({
    required this.cells,
    this.onTap,
    this.color,
    this.contextMenu,
  });
}
