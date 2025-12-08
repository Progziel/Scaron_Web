import 'package:adaptive_theme/adaptive_theme.dart';
import 'package:elios_app/services/notification_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb, debugPrint;
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:elios_app/initializer.dart';
import 'package:elios_app/presentation/view/elios_app.dart';
import 'package:universal_html/html.dart' as html;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Load environment variables first
  try {
    await dotenv.load(fileName: ".env");
    debugPrint('Environment variables loaded from .env');
  } catch (e) {
    debugPrint('Warning: Could not load .env file. Using default values.');
    debugPrint('Error: $e');
    // Continue with default values from app_constants.dart
  }
  
  try {
    // Initialize with timeout to prevent hanging
    await Initializer.initialize()
        .timeout(
          const Duration(seconds: 30),
          onTimeout: () {
            debugPrint('Initialization timeout - continuing anyway');
          },
        );
    
    NotificationService.init();
    final savedThemeMode = await AdaptiveTheme.getThemeMode();
    runApp(EliosApp(savedTheme: savedThemeMode));
  } catch (e, stackTrace) {
    // If initialization fails, still try to run the app
    debugPrint('Error during initialization: $e');
    debugPrint('Stack trace: $stackTrace');
    
    // Try to run app anyway
    try {
      final savedThemeMode = await AdaptiveTheme.getThemeMode();
      runApp(EliosApp(savedTheme: savedThemeMode));
    } catch (e2) {
      // Last resort - show error screen
      runApp(
        MaterialApp(
          home: Scaffold(
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Initialization Error'),
                  SizedBox(height: 16),
                  Text('$e'),
                  SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      // Reload page
                      if (kIsWeb) {
                        // ignore: avoid_web_libraries_in_flutter
                        html.window.location.reload();
                      }
                    },
                    child: Text('Reload'),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }
  }
}

// Figma Link: figma.com/file/RRRhvoqhUF7JxE11gv7b8i/Elios?node-id=369%3A5629&fuid=1409869846009716177

// COMMENTS ON FOLLOWING LINES FOR DUBGGING POINTERS:
// binding.dart -> line no 866 && 1287
// devtool.dart -> line no 17
// decoration_image.dart -> line no 721 till 725
//
//WEB CODE