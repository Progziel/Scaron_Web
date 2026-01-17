import 'dart:async';
import 'package:elios_app/core/styles/app_styles.dart';
import 'package:elios_app/core/styles/theme/app_color.dart';
import 'package:elios_app/core/widgets/confirmation_dialog.dart'
    show ConfirmationDialog;
import 'package:elios_app/initializer.dart';
import 'package:elios_app/navigation/app_navigation.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart'
    show
        LinearGradient,
        Alignment,
        FocusNode,
        BuildContext,
        VoidCallback,
        Color,
        IconData,
        SizedBox,
        EdgeInsets,
        Widget,
        TextStyle,
        KeyEventResult,
        ScaffoldMessenger,
        Colors,
        Icons,
        Icon,
        TextOverflow,
        Text,
        Expanded,
        Row,
        SnackBarBehavior,
        BorderRadius,
        RoundedRectangleBorder,
        SnackBarAction,
        SnackBar,
        Navigator,
        showDialog,
        showDatePicker,
        TimeOfDay,
        showTimePicker,
        MainAxisAlignment,
        MainAxisSize,
        AssetImage,
        CircleAvatar,
        FontWeight,
        Offset,
        GlobalKey,
        Size,
        RenderBox,
        BoxDecoration,
        Border,
        TextButton,
        IconButton,
        Material;
import 'package:flutter/services.dart'
    show HardwareKeyboard, LogicalKeyboardKey, KeyDownEvent;
import 'package:intl/intl.dart';
import "package:path/path.dart" as path;

(bool, String) get getToken {
  final token = localStorage.getBearerToken();
  return (token.isNotEmpty, token);
}

LinearGradient appGradient = LinearGradient(
  colors: [AppColors.primary, AppColors.primary],
  begin: Alignment.centerRight,
  end: Alignment.centerLeft,
);
BoxDecoration get appBorder => BoxDecoration(
      color: AppColors.white,
      border: Border.all(
        color: Colors.grey.withValues(alpha: 0.5),
      ),
      borderRadius: BorderRadius.circular(16),
    );
(Offset, Size)? getOffSetAndSize(GlobalKey widgetKey) {
  final RenderBox? renderBox =
      widgetKey.currentContext?.findRenderObject() as RenderBox?;
  if (renderBox == null) return null;
  final position = renderBox.localToGlobal(Offset.zero);
  final size = renderBox.size;
  return (position, size);
}

List<T> parseList<T>(data, T Function(Map<String, dynamic>) fromJson) {
  final parsedData = (data as List?)?.cast<Map<String, dynamic>>();
  return parsedData?.map(fromJson).toList().cast<T>() ?? [];
}

FocusNode getFieldFocusNode(void Function() callBack) {
  return FocusNode(
    onKeyEvent: (node, evt) {
      if (!HardwareKeyboard.instance.isShiftPressed &&
          HardwareKeyboard.instance.isLogicalKeyPressed(
            LogicalKeyboardKey.enter,
          )) {
        if (evt is KeyDownEvent) {
          callBack.call();
        }
        return KeyEventResult.handled;
      } else {
        return KeyEventResult.ignored;
      }
    },
  );
}

enum SnackbarType { success, info, warning, error }

Future<void> showCustomSnackbar({
  required BuildContext context,
  required String message,
  SnackbarType type = SnackbarType.info,
  Duration duration = const Duration(seconds: 3),
  String? actionLabel,
  VoidCallback? onActionPressed,
}) async {
  // Web only
  if (!kIsWeb) return;

  ScaffoldMessenger.of(context).clearSnackBars();

  final Color bgColor;
  final IconData icon;

  switch (type) {
    case SnackbarType.success:
      bgColor = const Color(0xFF4CAF50);
      icon = Icons.check_circle;
      break;
    case SnackbarType.info:
      bgColor = const Color(0xFF2196F3);
      icon = Icons.info;
      break;
    case SnackbarType.warning:
      bgColor = const Color(0xFFFF9800);
      icon = Icons.warning;
      break;
    case SnackbarType.error:
      bgColor = const Color(0xFFF44336);
      icon = Icons.error;
      break;
  }

  // Create a custom overlay entry for top-right positioning
  final overlay = Overlay.of(context);
  late OverlayEntry overlayEntry;

  overlayEntry = OverlayEntry(
    builder: (context) => Positioned(
      top: 24,
      right: 24,
      child: Material(
        color: Colors.transparent,
        child: Container(
          constraints: const BoxConstraints(maxWidth: 400),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: Colors.white, size: 24),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  message,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                  ),
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (actionLabel != null)
                TextButton(
                  onPressed: () {
                    onActionPressed?.call();
                    overlayEntry.remove();
                  },
                  child: Text(
                    actionLabel,
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
              IconButton(
                icon: const Icon(Icons.close, color: Colors.white, size: 20),
                onPressed: () => overlayEntry.remove(),
              ),
            ],
          ),
        ),
      ),
    ),
  );

  overlay.insert(overlayEntry);

  // Auto-remove after duration
  Future.delayed(duration, () {
    if (overlayEntry.mounted) {
      overlayEntry.remove();
    }
  });
}

String getNumberWithCommas(num number) {
  final formatter = NumberFormat('#,##0', "en");
  return formatter.format(number);
}

Future<bool> showConfirmationDialog({
  String? title,
  String? message,
  VoidCallback? onYesPressed,
  VoidCallback? onNoPressed,
}) async {
  final result = await showDialog<bool>(
    context: AppNavigation.navigatorKey.currentContext!,
    builder: (context) => ConfirmationDialog(
      title: title ?? "Confirm Action",
      message: message ?? "Are you sure you want to proceed?",
      onYesPressed: () {
        onYesPressed?.call();
        Navigator.of(context).pop(true);
      },
      onNoPressed: () {
        onNoPressed?.call();
        Navigator.of(context).pop(false);
      },
    ),
  );

  return result ?? false;
}

Future<DateTime?> selectStartDate(BuildContext context) async {
  final picked = await showDatePicker(
    context: context,
    initialDate: DateTime.now(),
    firstDate: DateTime.now(),
    lastDate: DateTime.now().add(const Duration(days: 365)),
  );
  if (picked != null) {
    if (context.mounted) {
      final time = await showTimePicker(
        context: context,
        initialTime: TimeOfDay.now(),
      );
      if (time != null) {
        final date = DateTime(
          picked.year,
          picked.month,
          picked.day,
          time.hour,
          time.minute,
        );

        return date;
      }
    }
  }
  return null;
}

Future<DateTime?> selectEndDate(
  BuildContext context, {
  DateTime? startDate,
}) async {
  final picked = await showDatePicker(
    context: context,
    initialDate: startDate ?? DateTime.now(),
    firstDate: startDate ?? DateTime.now(),
    lastDate: DateTime.now().add(const Duration(days: 365)),
  );
  if (picked != null) {
    if (context.mounted) {
      final time = await showTimePicker(
        context: context,
        initialTime: TimeOfDay.now(),
      );
      if (time != null) {
        final date = DateTime(
          picked.year,
          picked.month,
          picked.day,
          time.hour,
          time.minute,
        );
        return date;
      }
    }
  }
  return null;
}

TextStyle get headingStyle => const TextStyle(
      fontWeight: FontWeight.w600,
      color: Color(0xff717680),
      fontSize: 18,
    );
TextStyle get cellStyle => const TextStyle(
      fontWeight: FontWeight.w500,
      color: Color(0xff797979),
      fontSize: 16,
    );
String remainingTime(DateTime from, DateTime to) {
  final difference = to.difference(from);

  if (difference.inDays > 0) {
    return '${difference.inDays} day(s)';
  } else if (difference.inHours > 0) {
    return '${difference.inHours} hour(s)';
  } else if (difference.inMinutes > 0) {
    return '${difference.inMinutes} minute(s)';
  } else {
    return '${difference.inSeconds} second(s)';
  }
}

// bool isMe(int? userId) {
//   final user = getUser();
//   return user.id?.toString() == userId?.toString();
// }

String getFileNameFromUrl(String url) {
  try {
    final uri = Uri.parse(url);
    String fileName = path.basename(uri.path);
    if (fileName.isEmpty || !fileName.contains('.')) {
      fileName = 'file_${DateTime.now().millisecondsSinceEpoch}';
    }
    return fileName;
  } catch (e) {
    return 'file_${DateTime.now().millisecondsSinceEpoch}';
  }
}

String getFileExtension(String fileName) {
  return path.extension(fileName).toLowerCase().replaceFirst('.', '');
}

bool isImageFile(String extension) {
  return ['jpg', 'jpeg', 'png', 'gif', 'bmp', 'webp'].contains(extension);
}

IconData getFileIcon(String extension) {
  switch (extension) {
    case 'pdf':
      return Icons.picture_as_pdf;
    case 'doc':
    case 'docx':
      return Icons.description;
    case 'xls':
    case 'xlsx':
      return Icons.table_chart;
    case 'ppt':
    case 'pptx':
      return Icons.slideshow;
    case 'zip':
    case 'rar':
      return Icons.folder_zip;
    case 'mp4':
    case 'avi':
    case 'mkv':
      return Icons.video_file;
    case 'mp3':
    case 'wav':
    case 'aac':
      return Icons.audio_file;
    case 'jpg':
    case 'jpeg':
    case 'png':
    case 'gif':
    case 'bmp':
    case 'webp':
      return Icons.image;
    default:
      return Icons.insert_drive_file;
  }
}

Widget userCell(String name, String avatarPath) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.center,
    mainAxisSize: MainAxisSize.min,
    children: [
      CircleAvatar(radius: 16, backgroundImage: AssetImage(avatarPath)),
      const SizedBox(width: 8),
      Expanded(
        child: Text(
          name,
          style: AppStyles.body(fontWeight: FontWeight.w500),
          overflow: TextOverflow.ellipsis,
        ),
      ),
    ],
  );
}

TextStyle get columnStyle => AppStyles.body(fontWeight: FontWeight.w600);
// TextStyle get cellStyle => headingStyle;
