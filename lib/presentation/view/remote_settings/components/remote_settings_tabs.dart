import 'package:flutter/material.dart';

class RemoteSettingsTabs extends StatelessWidget {
  final List<String> sections;
  final String selectedSection;
  final Function(String) onSectionSelected;
  final bool isVertical;

  const RemoteSettingsTabs({
    super.key,
    required this.sections,
    required this.selectedSection,
    required this.onSectionSelected,
    this.isVertical = false,
  });

  @override
  Widget build(BuildContext context) {
    if (isVertical) {
      return Container(
        color: Colors.grey[100],
        child: ListView.builder(
          itemCount: sections.length,
          itemBuilder: (context, index) {
            final section = sections[index];
            final isSelected = section == selectedSection;

            return InkWell(
              onTap: () => onSectionSelected(section),
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: isSelected ? Colors.orange : Colors.transparent,
                  border: Border(
                    left: BorderSide(
                      color: isSelected ? Colors.orange : Colors.transparent,
                      width: 4,
                    ),
                  ),
                ),
                child: Text(
                  section,
                  style: TextStyle(
                    color: isSelected ? Colors.white : Colors.black87,
                    fontWeight:
                        isSelected ? FontWeight.bold : FontWeight.normal,
                  ),
                ),
              ),
            );
          },
        ),
      );
    }

    return Container(
      height: 50,
      color: Colors.grey[100],
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: sections.length,
        itemBuilder: (context, index) {
          final section = sections[index];
          final isSelected = section == selectedSection;

          return InkWell(
            onTap: () => onSectionSelected(section),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: isSelected ? Colors.orange : Colors.transparent,
                border: Border(
                  bottom: BorderSide(
                    color: isSelected ? Colors.orange : Colors.transparent,
                    width: 3,
                  ),
                ),
              ),
              child: Center(
                child: Text(
                  section,
                  style: TextStyle(
                    color: isSelected ? Colors.white : Colors.black87,
                    fontWeight:
                        isSelected ? FontWeight.bold : FontWeight.normal,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
