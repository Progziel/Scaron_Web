import 'package:elios_app/core/widgets/elios_responsiveness.dart';
import 'package:elios_app/presentation/view/plantmanagement/more_info_form.dart';
import 'package:flutter/material.dart';

class MoreInfoTabScreen extends StatefulWidget {
  final VoidCallback previousTab;
  final Function(String)? onGridTypeSelected; // ✅ added callback

  const MoreInfoTabScreen({
    super.key,
    required this.previousTab,
    this.onGridTypeSelected,
  });

  @override
  _MoreInfoTabScreenState createState() => _MoreInfoTabScreenState();
}

class _MoreInfoTabScreenState extends State<MoreInfoTabScreen> {
  final List<String> gridConnectionTypes = ['On-Grid', 'Off-Grid', 'Hybrid'];
  String? selectedGridType;

  void _handleGridTypeSelected(String value) {
    setState(() => selectedGridType = value);

    // 🔔 Call parent callback if provided
    widget.onGridTypeSelected?.call(value);
  }

  @override
  Widget build(BuildContext context) {
    return EliosResponsiveness(
      mobile: SingleChildScrollView(
        child: MoreInfoForm(
          previousTab: widget.previousTab,
          gridConnectionTypes: gridConnectionTypes,
          onGridTypeSelected: _handleGridTypeSelected,
          selectedGridType: selectedGridType,
          rowLayout: false,
        ),
      ),
      desktop: SingleChildScrollView(
        child: MoreInfoForm(
          previousTab: widget.previousTab,
          gridConnectionTypes: gridConnectionTypes,
          onGridTypeSelected: _handleGridTypeSelected,
          selectedGridType: selectedGridType,
          rowLayout: true,
        ),
      ),
    );
  }
}
