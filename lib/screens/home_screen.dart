// =============================================================================
// FILE: lib/screens/home_screen.dart
// STEP 4: First Screen
// =============================================================================
// PURPOSE: The first screen of our app - extracted to its own file
//
// WHY SEPARATE FILE?
// - main.dart configures the app (routes, themes)
// - home_screen.dart defines ONE screen's content
// - Easier to find and edit specific screens
// - Team members can work on different screens without conflicts
//
// COMPARE TO RAILS:
// - Like moving from inline view to partial:
//   BEFORE: <%= render inline: '...' %> in controller
//   AFTER:  <%= render 'home/index' %> (separate file)
//
// NAMING CONVENTION:
// - Files: snake_case (home_screen.dart)
// - Classes: PascalCase (HomeScreen)
// - This matches Rails: home_controller.rb → HomeController
// =============================================================================

// =============================================================================
// IMPORTS
// =============================================================================
// This file needs Material Design widgets, so we import it.
// 
// LEARN: Every Dart file that uses Flutter widgets MUST import material.dart
// (or cupertino.dart for iOS-style, but material is most common)
//
// NOTE: We DON'T need to import main.dart
// - HomeScreen doesn't depend on MyApp
// - It only needs Flutter's widgets
// - This is good - loose coupling between files
import 'package:flutter/material.dart';

// =============================================================================
// HomeScreen WIDGET
// =============================================================================
// This is a StatefulWidget because we'll add interactivity later.
// For now, it just displays static content.
//
// ANATOMY:
// class HomeScreen extends StatefulWidget
//       ^^^^^^^^^^^   ^^^^^^^^^^^^^^^^
//       Widget name   It can have changing state
//
// PUBLIC vs PRIVATE:
// - HomeScreen = public (no underscore)
//   Other files can import and use it
// 
// - _HomeScreenState = private (underscore prefix)
//   Only visible inside this file
//   Other files don't need to know about it
class HomeScreen extends StatefulWidget {
  // Constructor with super.key (standard Flutter pattern)
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

// =============================================================================
// _HomeScreenState - The State Object
// =============================================================================
// Private class that manages the screen's data and UI.
//
// LEARN: The underscore makes it private to this file
// This is Dart's encapsulation - hide implementation details
// Like private methods in Ruby classes
class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    // =============================================================================
    // Scaffold - Standard Screen Layout
    // =============================================================================
    // Scaffold provides the standard Material Design screen structure:
    // - AppBar at the top
    // - Body in the middle
    // - FAB floating above
    return Scaffold(
      // =============================================================================
      // AppBar - Top Navigation
      // =============================================================================
      appBar: AppBar(
        title: const Text('Teaching App'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        elevation: 4,
      ),

      // =============================================================================
      // Body - Main Content
      // =============================================================================
      // The body is where the screen's main content goes.
      // 
      // CURRENT STRUCTURE:
      // Center → Column → [Text, SizedBox, Text]
      //
      // READS AS:
      // "Center a Column that contains three widgets:
      //   1. A Text widget saying 'Hello, World!'
      //   2. A SizedBox for spacing
      //   3. A Text widget saying 'Welcome to Flutter!'"
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // First text - large heading
            Text(
              'Hello, World!',
              style: Theme.of(context).textTheme.headlineLarge,
            ),
            
            // Spacer - adds vertical space
            // Like margin-bottom in CSS
            const SizedBox(height: 16),
            
            // Second text - body style
            Text(
              'Welcome to Flutter!',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ],
        ),
      ),
      
      // =============================================================================
      // FloatingActionButton
      // =============================================================================
      // FAB for the primary action (we'll add functionality later)
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Empty for now - will add functionality in Step 7
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}

// =============================================================================
// CHECKPOINT: Step 4 Screen File Complete
// =============================================================================
// YOU SHOULD NOW UNDERSTAND:
// ✓ How to create a separate screen file
// ✓ Import statements within your app
// ✓ Public widgets vs private state classes
// ✓ File naming conventions
//
// FILE STRUCTURE:
// lib/
//   ├── main.dart              (uses HomeScreen)
//   └── screens/
//       └── home_screen.dart   (defines HomeScreen)
//
// KEY CONCEPTS:
// - Each screen = one file in screens/
// - Import material.dart in every UI file
// - Underscore prefix = private to file
// - Loose coupling (files don't depend on each other unnecessarily)
//
// NEXT: Step 5 will wrap this content in a visual container (Card/Container)
// =============================================================================
