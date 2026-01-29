// =============================================================================
// FILE: lib/main.dart
// STEP 4: First Screen in Separate File
// =============================================================================
// PURPOSE: Learn proper file organization and imports
//
// WHAT WE CHANGED:
// - Moved HomeScreen to lib/screens/home_screen.dart
// - Added import statement to use it
// - main.dart is now just configuration
//
// FILE RELATIONSHIPS:
// lib/main.dart
//   └── imports lib/screens/home_screen.dart
//         └── imports package:flutter/material.dart
//
// LEARNING GOALS:
// 1. Understand Dart/Flutter file organization
// 2. Use import statements
// 3. Separate configuration from presentation
// 4. See how files connect in a Flutter app
// =============================================================================

// =============================================================================
// IMPORTS
// =============================================================================

// Import Flutter's Material Design library (always needed)
import 'package:flutter/material.dart';

// Import our custom screen file
// 
// ANATOMY OF THIS IMPORT:
// import 'package:flutter_teaching_app/screens/home_screen.dart';
//        ^^^^^^^^^^^^^^^^^^^^^  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
//        Package name           File path within lib/
//
// LEARN: The package name comes from pubspec.yaml
// The path after / is relative to the lib/ folder
// lib/screens/home_screen.dart → 'package:NAME/screens/home_screen.dart'
//
// WHY 'package:' PREFIX?
// - Tells Dart this is a package import (not a relative file import)
// - Works across all platforms consistently
// - Required for Flutter plugins and your own package files
//
// ALTERNATIVE: Relative imports
// import 'screens/home_screen.dart';  (no package: prefix)
// - Works but less common in Flutter
// - Can cause issues with some tooling
// - Package imports are the standard
import 'package:flutter_teaching_app/screens/home_screen.dart';

// =============================================================================
// MAIN ENTRY POINT
// =============================================================================
void main() {
  runApp(const MyApp());
}

// =============================================================================
// MyApp - Application Configuration
// =============================================================================
// Notice how simple main.dart is now!
// It only handles:
// - MaterialApp configuration
// - Theme setup
// - Which screen to show first
//
// The actual screen content is in screens/home_screen.dart
//
// COMPARE TO RAILS:
// - main.dart = config/application.rb + config/routes.rb
// - screens/ folder = app/views/ or app/controllers/
// - Separation makes code organized and maintainable
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Teaching App',
      
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          brightness: Brightness.light,
        ),
        useMaterial3: true,
      ),

      // =============================================================================
      // USING THE IMPORTED SCREEN
      // =============================================================================
      // HomeScreen comes from our import at the top of the file.
      // Dart knows where to find it because of the import statement.
      //
      // LEARN: This is how files connect in Flutter:
      // 1. File A defines a widget
      // 2. File B imports File A
      // 3. File B uses the widget from File A
      //
      // COMPARE TO RAILS:
      // - Like rendering a partial from a view
      // - <%= render 'home_screen' %>
      // - The import is like require_relative in Ruby
      home: const HomeScreen(),
    );
  }
}

// =============================================================================
// CHECKPOINT: Step 4 Complete - File Organization
// =============================================================================
// YOU SHOULD NOW UNDERSTAND:
// ✓ How to split code across multiple files
// ✓ How import statements work
// ✓ Package imports vs relative imports
// ✓ Separation of concerns (config vs presentation)
//
// FILE STRUCTURE CREATED:
// lib/
//   ├── main.dart              (app configuration)
//   └── screens/
//       └── home_screen.dart   (screen content - see this file!)
//
// KEY CONCEPT:
// - main.dart stays small and focused
// - Each screen gets its own file in screens/
// - Import connects the files
//
// TRY THIS:
// 1. Look at lib/screens/home_screen.dart to see the extracted code
// 2. Change the seedColor in main.dart - see it affect the screen
// 3. Add a comment in home_screen.dart - see how files are independent
//
// IF STUCK: 
// - git checkout step-04-first-screen
// - Check that lib/screens/home_screen.dart exists
//
// NEXT: Step 5 - Wrap content in a visual container (Box)
// =============================================================================
