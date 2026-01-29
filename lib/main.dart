// =============================================================================
// FILE: lib/main.dart
// STEP 3: Material Design Library
// =============================================================================
// PURPOSE: Learn the core Material Design widgets and proper app structure
//
// WHAT WE CHANGED FROM STEP 2:
// - Stripped back to the essentials (removed counter app complexity)
// - Focus on Material Design components
// - Clean separation of concerns
//
// LEARNING GOALS:
// 1. Understand MaterialApp as the root wrapper
// 2. Use Scaffold for standard screen structure
// 3. Apply Material theme consistently
// 4. Structure widgets hierarchically
// =============================================================================

// =============================================================================
// IMPORTS
// =============================================================================
// material.dart contains ALL Material Design widgets
// This one import gives you: buttons, cards, text fields, navigation, etc.
//
// DECISION: material.dart vs cupertino.dart
// - material.dart = Android-style (this file)
// - cupertino.dart = iOS-style (separate design system)
// - You can mix them, but usually pick one for consistency
import 'package:flutter/material.dart';

// =============================================================================
// MAIN ENTRY POINT
// =============================================================================
void main() {
  // runApp() inflates the widget tree and attaches to the screen
  runApp(const MyApp());
}

// =============================================================================
// MyApp - Application Root
// =============================================================================
// This widget configures the entire application.
// It's like the application.rb in Rails - sets up everything once.
//
// WHY StatelessWidget?
// - App configuration (theme, title) doesn't change during runtime
// - No user interaction at this level
// - Static configuration is perfect for StatelessWidget
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // =============================================================================
    // MaterialApp - The Foundation
    // =============================================================================
    // MaterialApp is REQUIRED for Material Design apps.
    // It provides:
    // - Theme system (colors, fonts, shapes)
    // - Navigation (routing between screens)
    // - Localization (multiple languages)
    // - Accessibility features
    // - Standard Material behaviors (ripples, animations)
    //
    // COMPARE TO RAILS:
    // - Like ApplicationController + layouts/application.html.erb
    // - Wraps all screens with common configuration
    // - Defines the "chrome" around your content
    return MaterialApp(
      // App title shown in:
      // - Android task switcher
      // - Browser tab (web)
      // - Window title (desktop)
      title: 'Teaching App',

      // =============================================================================
      // Theme Configuration
      // =============================================================================
      // ThemeData defines the visual appearance of ALL widgets.
      // It's like your CSS variables + Bootstrap theme combined.
      //
      // fromSeed() creates a complete color scheme from ONE color.
      // Flutter generates:
      // - Primary color (main brand color)
      // - Secondary/accent color
      // - Background colors
      // - Error colors
      // - Text colors (with proper contrast)
      //
      // WHY fromSeed()?
      // - Ensures color harmony (colors work well together)
      // - Follows Material Design 3 guidelines
      // - Generates both light and dark variants
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,  // Try changing to Colors.green, Colors.orange, etc.
          brightness: Brightness.light,  // Brightness.dark for dark mode
        ),
        // UseMaterial3 enables the latest Material Design (Material You)
        useMaterial3: true,
      ),

      // =============================================================================
      // HOME - The First Screen
      // =============================================================================
      // The home property defines which screen shows when app starts.
      // It's like root 'pages#home' in Rails routes.
      //
      // We're using a simple widget for now.
      // In Step 4, we'll extract this to a separate file.
      home: const HomeScreen(),
    );
  }
}

// =============================================================================
// HomeScreen - Our First Custom Screen
// =============================================================================
// This is a simple screen with a greeting.
// 
// WHY StatefulWidget?
// - We MIGHT want to add interactive elements later
// - For now, it's overkill, but shows the pattern
// - Step 7 will add actual state (counter)
//
// ANATOMY BREAKDOWN:
// class HomeScreen extends StatefulWidget { ... }
//       ^^^^^^^^^^^              ^^^^^^^^^^^^^^^^
//       Widget name              Type (can have changing state)
//
// LEARN: Widget names should describe WHAT they are
// - HomeScreen = the home screen
// - UserProfileCard = a card showing user profile
// - LoginForm = a form for logging in
// - Bad names: Widget1, MyWidget, ScreenABC
class HomeScreen extends StatefulWidget {
  // Constructor - creates instances of this widget
  // const = this widget is immutable (doesn't change after creation)
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

// =============================================================================
// _HomeScreenState - The State Object
// =============================================================================
// Private class (underscore prefix) that holds mutable data.
// This is where we'd put counters, form values, loading states, etc.
//
// CURRENTLY: Empty state - just builds the UI
// NEXT STEPS: Will add counter state in Step 7
class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    // =============================================================================
    // Scaffold - Standard Screen Layout
    // =============================================================================
    // Scaffold implements the basic Material Design screen layout:
    //
    //  ┌─────────────────────────────────┐
    //  │ AppBar (top navigation)         │
    //  ├─────────────────────────────────┤
    //  │                                 │
    //  │ Body (main content)             │
    //  │                                 │
    //  ├─────────────────────────────────┤
    //  │ BottomNavigationBar (optional)  │
    //  └─────────────────────────────────┘
    //
    // LEARN: Scaffold is like a Rails layout
    // It gives you the standard structure - you fill in the parts
    return Scaffold(
      // =============================================================================
      // AppBar - Top Navigation
      // =============================================================================
      // AppBar is the standard Material Design app bar.
      // Features:
      // - Title in the center or left
      // - Leading icon (usually back button or hamburger menu)
      // - Action icons on the right
      // - Elevation/shadow (can be customized)
      //
      // COMPARE TO RAILS:
      // - Like your navbar/header partial
      // - Usually includes logo, navigation links, user menu
      appBar: AppBar(
        // Title widget - usually Text, but can be any widget
        title: const Text('Teaching App'),
        
        // Background color from theme
        // context gives us access to the theme defined in MaterialApp
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        
        // elevation = shadow depth (0 = flat, 4 = standard, 8 = prominent)
        elevation: 4,
      ),

      // =============================================================================
      // Body - Main Content Area
      // =============================================================================
      // The body is where your screen's main content goes.
      // It's like the yield in a Rails layout.
      //
      // LEARN: Widget hierarchy matters!
      // Center → Column → [Text, Text]
      // This reads: "Center a Column containing two Text widgets"
      body: Center(
        // Column arranges children vertically
        child: Column(
          // mainAxisAlignment controls vertical positioning
          // .center = vertically centered
          // .start = top aligned
          // .end = bottom aligned
          // .spaceAround = evenly distributed with space
          mainAxisAlignment: MainAxisAlignment.center,
          
          // Children are the widgets inside the Column
          children: [
            // Text widget displays text
            // style: Theme.of(context).textTheme... applies theme typography
            //
            // LEARN: textTheme has predefined styles:
            // - displayLarge/.../Small (huge headings)
            // - headlineLarge/.../Small (section headings)
            // - titleLarge/.../Small (card titles, list items)
            // - bodyLarge/.../Small (paragraph text)
            // - labelLarge/.../Small (buttons, captions)
            Text(
              'Hello, World!',
              style: Theme.of(context).textTheme.headlineLarge,
            ),
            
            // SizedBox adds empty space
            // It's like margin in CSS
            const SizedBox(height: 16),  // 16 logical pixels
            
            // Second text with smaller style
            Text(
              'Welcome to Flutter!',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ],
        ),
      ),
      
      // =============================================================================
      // FloatingActionButton - Primary Action
      // =============================================================================
      // FAB is a circular button floating above content.
      // Rules:
      // - Only ONE FAB per screen
      // - Should be the MOST IMPORTANT action
      // - Positioned bottom-right by default
      //
      // COMPARE TO RAILS:
      // - Like a prominent "New" or "Create" button
      // - Fixed position, always visible
      floatingActionButton: FloatingActionButton(
        // onPressed is called when user taps the button
        // For now, it does nothing (null callback)
        // We'll add functionality in later steps
        onPressed: () {
          // TODO: Add functionality in Step 7
        },
        
        // Icon inside the button
        // Icons.XXX provides Material Design icons
        child: const Icon(Icons.add),
      ),
    );
  }
}

// =============================================================================
// CHECKPOINT: Step 3 Complete - Material Design Basics
// =============================================================================
// YOU SHOULD NOW UNDERSTAND:
// ✓ MaterialApp configures the entire application
// ✓ ThemeData controls colors and visual style
// ✓ Scaffold provides standard screen structure
// ✓ AppBar, body, and FAB are Scaffold components
// ✓ Column arranges widgets vertically
// ✓ Theme.of(context) accesses the current theme
//
// KEY MATERIAL WIDGETS INTRODUCED:
// - MaterialApp (root wrapper)
// - Scaffold (screen structure)
// - AppBar (top navigation)
// - Column (vertical layout)
// - Center (centering layout)
// - Text (text display)
// - FloatingActionButton (primary action)
//
// TRY THIS:
// 1. Change seedColor to Colors.green, Colors.red, Colors.purple
// 2. Change headlineLarge to displayLarge (bigger text)
// 3. Add more SizedBox height between texts
// 4. Change FAB icon to Icons.favorite or Icons.home
//
// IF STUCK: git checkout step-03-material
// NEXT: Step 4 - Extract screen to separate file
// =============================================================================
