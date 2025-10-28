
import 'package:elios_app/core/utils/utils.dart';
import 'package:elios_app/core/widgets/overlays/reporting/components/reports_base_overlay.dart';
import 'package:elios_app/core/widgets/overlays/sub_admin_overlay/sub_admin_selection_overaly.dart';
import 'package:elios_app/data/models/user_model/sub_admin_model.dart' show SubAdminModel;
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';



class SubAdminOverlay extends StatefulWidget {
  final Function(List<SubAdminModel>)? onSubAdminsChanged;

  const SubAdminOverlay({super.key, this.onSubAdminsChanged});

  @override
  State<SubAdminOverlay> createState() => _SubAdminOverlayState();
}

class _SubAdminOverlayState extends State<SubAdminOverlay> {
  final _widgetKey = GlobalKey();
  final layerLink = LayerLink();
  List<SubAdminModel> subAdmins = [
    SubAdminModel(id: 'sub admin 1', name: 'Sub Admin 1', isSelected: true),
    SubAdminModel(id: 'sub admin 2', name: 'Sub Admin 2'),
    SubAdminModel(id: 'sub admin 3', name: 'Sub Admin 3'),
    SubAdminModel(id: 'sub admin 4', name: 'Sub Admin 4'),
    SubAdminModel(id: 'sub admin 5', name: 'Sub Admin 5'),
  ];

  OverlayEntry? _overlayEntry;

  void _showOverlay() {
    final result = getOffSetAndSize(_widgetKey);
    if (result == null) return;
    _overlayEntry = OverlayEntry(
      builder: (context) => ReportsBaseOverlay(
        position: Offset(-100, result.$2.height + 8),
        layerLink: layerLink,
        onClose: _removeOverlay,
        child: SubAdminSelectionOverlay(
          subAdmins: subAdmins,
          onSubAdminsChanged: (updatedSubAdmins) {
            setState(() {
              subAdmins = updatedSubAdmins;
            });
            widget.onSubAdminsChanged?.call(updatedSubAdmins);
          },
          onClose: _removeOverlay,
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
    final selectedCount = subAdmins.where((sa) => sa.isSelected).length;

    return CompositedTransformTarget(
      link: layerLink,
      child: InkWell(
        key: _widgetKey,
        onTap: _showOverlay,
        child: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: Colors.black45),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                "$selectedCount Sub Admin${selectedCount != 1 ? 's' : ''} Selected",
              ),
              const Gap(10),
              const Icon(Icons.arrow_drop_down),
            ],
          ),
        ),
      ),
    );
  }
}