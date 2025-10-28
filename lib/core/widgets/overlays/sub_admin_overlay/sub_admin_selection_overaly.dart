import 'package:elios_app/core/widgets/overlays/reporting/components/reports_check_box.dart';
import 'package:elios_app/core/widgets/overlays/reporting/components/reports_search_field.dart';
import 'package:elios_app/data/models/user_model/sub_admin_model.dart';
import 'package:flutter/material.dart';


class SubAdminSelectionOverlay extends StatefulWidget {
  final List<SubAdminModel> subAdmins;
  final Function(List<SubAdminModel>) onSubAdminsChanged;
  final VoidCallback onClose;

  const SubAdminSelectionOverlay({
    super.key,
    required this.subAdmins,
    required this.onSubAdminsChanged,
    required this.onClose,
  });

  @override
  State<SubAdminSelectionOverlay> createState() => _SubAdminSelectionOverlayState();
}

class _SubAdminSelectionOverlayState extends State<SubAdminSelectionOverlay> {
  late List<SubAdminModel> filteredSubAdmins;
  late List<SubAdminModel> workingSubAdmins;
  final TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    workingSubAdmins = widget.subAdmins.map((subAdmin) => subAdmin.copyWith()).toList();
    filteredSubAdmins = workingSubAdmins;
  }

  void _filterSubAdmins(String query) {
    setState(() {
      if (query.isEmpty) {
        filteredSubAdmins = workingSubAdmins;
      } else {
        filteredSubAdmins = workingSubAdmins
            .where((subAdmin) =>
                subAdmin.name.toLowerCase().contains(query.toLowerCase()) ||
                subAdmin.id.toLowerCase().contains(query.toLowerCase()))
            .toList();
      }
    });
  }

  void _toggleSubAdmin(int index, bool? value) {
    setState(() {
      final subAdminIndex = workingSubAdmins
          .indexWhere((subAdmin) => subAdmin.id == filteredSubAdmins[index].id);
      if (subAdminIndex != -1) {
        workingSubAdmins[subAdminIndex] =
            workingSubAdmins[subAdminIndex].copyWith(isSelected: value ?? false);
        filteredSubAdmins[index] =
            filteredSubAdmins[index].copyWith(isSelected: value ?? false);
      }
    });
    widget.onSubAdminsChanged(workingSubAdmins);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Text(
                "${workingSubAdmins.where((sa) => sa.isSelected).length} Sub Admin selected",
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const Spacer(),
              const Icon(Icons.sort, size: 20),
              const SizedBox(width: 8),
              const Icon(Icons.filter_alt_outlined, size: 20),
            ],
          ),
        ),
        ReportsSearchField(
          hintText: 'Search',
          controller: searchController,
          onChanged: _filterSubAdmins,
        ),
        SizedBox(
          height: 200,
          child: ListView.builder(
            itemCount: filteredSubAdmins.length,
            itemBuilder: (context, index) {
              final subAdmin = filteredSubAdmins[index];
              return ReportsCheckBox(
                title: subAdmin.id,
                isSelected: subAdmin.isSelected,
                onChanged: (value) => _toggleSubAdmin(index, value),
              );
            },
          ),
        ),
      ],
    );
  }
}