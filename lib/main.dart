import 'package:adaptive_theme/adaptive_theme.dart';
import 'package:elios_app/services/notification_service.dart';
import 'package:flutter/material.dart';
import 'package:elios_app/initializer.dart';
import 'package:elios_app/presentation/view/elios_app.dart';

Future<void> main() async {
  await Initializer.initialize();
  NotificationService.init();
  final savedThemeMode = await AdaptiveTheme.getThemeMode();
  runApp(EliosApp(savedTheme: savedThemeMode));
}

// Figma Link: figma.com/file/RRRhvoqhUF7JxE11gv7b8i/Elios?node-id=369%3A5629&fuid=1409869846009716177

// COMMENTS ON FOLLOWING LINES FOR DUBGGING POINTERS:
// binding.dart -> line no 866 && 1287
// devtool.dart -> line no 17
// decoration_image.dart -> line no 721 till 725
//
//WEB CODE