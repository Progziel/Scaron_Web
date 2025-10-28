import 'package:elios_app/core/styles/app_images.dart';
import 'package:elios_app/core/utils/utils.dart' show getOffSetAndSize;
import 'package:elios_app/core/widgets/image_shell_component.dart';
import 'package:elios_app/core/widgets/overlays/filter_overlay/user_filter_component.dart';
import 'package:elios_app/core/widgets/overlays/reporting/components/reports_base_overlay.dart';
import 'package:elios_app/data/models/user_model/user_model.dart'; // For UserRole enum
import 'package:flutter/material.dart';

class UserFilter extends StatefulWidget {
  final Function(Map<String, dynamic>)? onFiltersChanged;
  final UserRole userRole;
  final bool isDashboardFilter;
  final bool isReportingFilter;
  final bool isAlertFilter;

  const UserFilter(
      {super.key,
      this.onFiltersChanged,
      required this.userRole,
      this.isDashboardFilter = false,
      this.isReportingFilter = false, // default false
      this.isAlertFilter = false});

  @override
  State<UserFilter> createState() => _UserFilterState();
}

class _UserFilterState extends State<UserFilter> {
  OverlayEntry? _overlayEntry;
  final _widgetKey = GlobalKey();
  final layerLink = LayerLink();

  void _showOverlay() {
    final result = getOffSetAndSize(_widgetKey);
    if (result == null) return;

    final screenWidth = MediaQuery.of(context).size.width;
    final offsetX =
        screenWidth < 600 ? -result.$2.width.toDouble() / 2 : -300.0;

    _overlayEntry = OverlayEntry(
      builder: (context) => ReportsBaseOverlay(
        position: Offset(offsetX, result.$2.height.toDouble() + 8.0),
        layerLink: layerLink,
        onClose: _removeOverlay,
        child: UserFilterComponent(
          onClose: _removeOverlay,
          onFiltersChanged: (filters) {
            widget.onFiltersChanged?.call(filters);
          },
          userRole: widget.userRole,
          isDashboardFilter: widget.isDashboardFilter,
          isReportingFilter: widget.isReportingFilter,
          isAlertFilter: widget.isAlertFilter,
        ),
      ),
    );

    Overlay.of(context).insert(_overlayEntry!);
  }

  void _removeOverlay() {
    _overlayEntry?.remove();
    _overlayEntry = null;
  }

  @override
  Widget build(BuildContext context) {
    return CompositedTransformTarget(
      link: layerLink,
      child: ImageShellComponent(
        onTap: _showOverlay,
        key: _widgetKey,
        image: AppImages.filter,
      ),
    );
  }

  @override
  void dispose() {
    _removeOverlay();
    super.dispose();
  }
}