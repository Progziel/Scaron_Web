import 'package:elios_app/core/styles/app_styles.dart';
import 'package:flutter/material.dart';

import '../../styles/theme/app_color.dart';

class CrudPopUpMenu extends StatelessWidget {
  final VoidCallback? onView;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;
  final String viewText;
  final String editText;
  final String deleteText;
  final bool showViewIcon;
  final bool showEditIcon;
  final bool showDeleteIcon;
  final bool showViewBn;
  final bool showEditBn;
  final bool showDeleteBn;
  final IconData? editIcon;

  const CrudPopUpMenu({
    super.key,
    this.onView,
    this.onEdit,
    this.onDelete,
    this.showDeleteIcon = true,
    this.showEditIcon = true,
    this.showViewIcon = true,
    this.viewText = "View",
    this.editText = "Edit",
    this.deleteText = "Delete",
    this.editIcon,
     this.showViewBn = true,
     this.showEditBn = true,
     this.showDeleteBn = true,
  });

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<int>(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      color: Colors.white,
      icon: Icon(Icons.more_vert_outlined, size: 25),
      onSelected: (value) {
        if (value == 0) {
          onView?.call();
        } else if (value == 1) {
          onEdit?.call();
        } else if (value == 2) {
          onDelete?.call();
        }
      },
      itemBuilder: (context) => [
        if (showViewBn)
          PopupMenuItem(
            value: 0,
            child: Row(
              children: [
                Visibility(
                  visible: showViewIcon,
                  child: const Icon(
                    Icons.visibility_outlined,
                    color: Color(0xff6C6C6C),
                    size: 18,
                  ),
                ),
                SizedBox(width: 10),
                Text(viewText, style: AppStyles.body2()),
              ],
            ),
          ),
        if (showEditBn)
          PopupMenuItem(
            value: 1,
            child: Row(
              children: [
                Visibility(
                  visible: showEditIcon,
                  child: Icon(
                    editIcon ?? Icons.edit_outlined,
                    color: Color(0xff6C6C6C),
                    size: 18,
                  ),
                ),
                SizedBox(width: 10),
                Text(editText, style: AppStyles.body2()),
              ],
            ),
          ),
        if (showDeleteBn)
          PopupMenuItem(
            value: 2,
            child: Row(
              children: [
                Visibility(
                  visible: showDeleteIcon,
                  child: Icon(
                    Icons.delete_outline,
                    color: AppColors.errors,
                    size: 18,
                  ),
                ),
                SizedBox(width: 10),
                Text(deleteText,
                    style: AppStyles.body2(color: AppColors.errors)),
              ],
            ),
          ),
      ],
    );
  }
}
