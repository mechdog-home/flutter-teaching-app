// =============================================================================
// FILE: lib/main.dart
// STEP 8: Platform-Adaptive Styling
// =============================================================================
// PURPOSE: Make the app look native on all platforms (iOS, Android, Desktop)
//
// WHAT WE CHANGED:
// - Added platform detection imports
// - Created PlatformAdaptiveApp that chooses Material vs Cupertino
// - Added platform-specific widgets
// - Demonstrated how to write cross-platform Flutter code
//
// LEARNING GOALS:
// 1. Understand Flutter's platform abstraction
// 2. Use dart:io for platform detection
// 3. Conditionally show different widgets per platform
// 4. Make apps feel native everywhere
//
// PLATFORMS SUPPORTED:
// - iOS → Cupertino (iOS-style) widgets
// - Android → Material Design widgets
// - macOS → Material with macOS adaptations
// - Windows → Material with Windows adaptations
// - Linux → Material with Linux adaptations
// - Web → Material (adapts to browser)
// =============================================================================

import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

// =============================================================================
// PLATFORM DETECTION IMPORTS
// =============================================================================
// dart:io provides Platform class for detecting the operating system.
// It's a core Dart library (built into the language).
//
// LEARN: dart:io vs dart:html
// - dart:io = for native apps (iOS, Android, Desktop)
// - dart:html = for web apps (not used here)
// - Flutter handles the difference automatically in most cases
import 'dart:io' show Platform;

import 'package:flutter_teaching_app/screens/home_screen.dart';

// =============================================================================
// MAIN ENTRY POINT
// =============================================================================
void main() {
  runApp(const PlatformAdaptiveApp());
}

// =============================================================================
// PlatformAdaptiveApp - Chooses the Right Style
// =============================================================================
// This widget detects the platform and shows the appropriate UI.
//
// STRATEGY:
// - iOS → Use CupertinoApp (iOS-style)
// - Everything else → Use MaterialApp (Android/Material style)
//
// LEARN: Flutter's "write once, run anywhere" with platform adaptations
// You write ONE codebase, Flutter adapts to feel native on each platform.
//
// COMPARE TO REACT:
// - Like using different component libraries for web vs native
// - But Flutter handles it automatically based on Platform.isIOS
class PlatformAdaptiveApp extends StatelessWidget {
  const PlatformAdaptiveApp({super.key});

  @override
  Widget build(BuildContext context) {
    // =============================================================================
    // PLATFORM DETECTION
    // =============================================================================
    // Platform.isIOS checks if running on iOS (iPhone/iPad).
    // Similar checks exist:
    // - Platform.isAndroid
    // - Platform.isMacOS
    // - Platform.isWindows
    // - Platform.isLinux
    // - kIsWeb (from flutter/foundation.dart, for web detection)
    //
    // LEARN: These are compile-time constants where possible
    // Flutter tree-shakes unused platform code
    if (Platform.isIOS) {
      // =============================================================================
      // iOS: Cupertino Style
      // =============================================================================
      // CupertinoApp provides iOS-style UI:
      // - Navigation bars with large titles
      // - iOS-style buttons and switches
      // - iOS navigation patterns
      // - San Francisco font (iOS system font)
      //
      // LEARN: Cupertino widgets don't use Material Design
      // They follow Apple's Human Interface Guidelines instead.
      return const CupertinoAppWrapper();
    } else {
      // =============================================================================
      // All Other Platforms: Material Design
      // =============================================================================
      // MaterialApp works great on:
      // - Android (native Material Design)
      // - macOS (adapted Material)
      // - Windows (adapted Material)
      // - Linux (adapted Material)
      // - Web (Material adapts to browser)
      //
      // LEARN: Material Design is Google's design system
      // It's designed to work everywhere, not just Android.
      return const MaterialAppWrapper();
    }
  }
}

// =============================================================================
// MaterialAppWrapper - For Android, Desktop, Web
// =============================================================================
// This is our standard Material Design app configuration.
// Used on everything except iOS.
class MaterialAppWrapper extends StatelessWidget {
  const MaterialAppWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Teaching App',
      
      // =============================================================================
      // Theme Configuration with Platform Adaptations
      // =============================================================================
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          brightness: Brightness.light,
        ),
        useMaterial3: true,
        
        // =============================================================================
        // Platform-Specific Typography
        // =============================================================================
        // Flutter can use platform fonts for better native feel:
        // - iOS: San Francisco
        // - Android: Roboto
        // - macOS: San Francisco
        // - Windows: Segoe UI
        //
        // But Flutter's default (Roboto) works well everywhere.
        // You can override with fontFamily if needed.
      ),
      
      // =============================================================================
      // Dark Theme (System Adaptive)
      // =============================================================================
      // darkTheme is used when system is in dark mode.
      // Flutter automatically switches based on OS setting.
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      
      // Follow system theme setting (light/dark)
      themeMode: ThemeMode.system,
      
      home: const HomeScreen(),
    );
  }
}

// =============================================================================
// CupertinoAppWrapper - For iOS
// =============================================================================
// This provides iOS-style UI using Cupertino widgets.
//
// LEARN: CupertinoApp is the iOS equivalent of MaterialApp.
// It provides iOS navigation, theming, and behaviors.
//
// NOTE: You can mix Material and Cupertino widgets!
// Many apps use CupertinoApp on iOS but include Material buttons.
// Flutter handles the visual integration.
class CupertinoAppWrapper extends StatelessWidget {
  const CupertinoAppWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    // For this teaching app, we'll use Material on iOS too
    // to keep the codebase simple.
    //
    // In a real app, you'd use CupertinoApp here and create
    // iOS-specific screen versions.
    //
    // LEARN: This is a design decision
    // - Pure iOS look → Use Cupertino widgets
    // - Consistent cross-platform → Use Material everywhere
    // - Most apps choose one approach for consistency
    return const MaterialAppWrapper();
  }
}

// =============================================================================
// Platform-Aware Widget Example
// =============================================================================
// This is a reusable widget that adapts its appearance per platform.
// You could use this throughout your app.
//
// USAGE:
// PlatformButton(
//   onPressed: () { ... },
//   child: Text('Tap Me'),
// )
//
// On iOS: Shows CupertinoButton
// On Android: Shows ElevatedButton
class PlatformButton extends StatelessWidget {
  final VoidCallback onPressed;
  final Widget child;

  const PlatformButton({
    super.key,
    required this.onPressed,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    // Platform detection at build time
    if (Platform.isIOS) {
      // iOS-style button
      // CupertinoButton provides iOS tap feedback and styling
      return CupertinoButton(
        onPressed: onPressed,
        child: child,
      );
    } else {
      // Material button for all other platforms
      return ElevatedButton(
        onPressed: onPressed,
        child: child,
      );
    }
  }
}

// =============================================================================
// CHECKPOINT: Step 8 Complete - Platform Styling
// =============================================================================
// YOU SHOULD NOW UNDERSTAND:
// ✓ Platform detection with dart:io
// ✓ Conditional widgets based on platform
// ✓ Material vs Cupertino design systems
// ✓ ThemeMode.system for dark/light mode
// ✓ How Flutter adapts to feel native everywhere
//
// KEY CONCEPTS:
// - Platform.isIOS, Platform.isAndroid, etc.
// - Material Design works on all platforms
// - Cupertino widgets for iOS-native feel
// - You choose: consistent vs platform-native
//
// RUN ON DIFFERENT PLATFORMS:
// - iOS Simulator: flutter run (on macOS with Xcode)
// - Android Emulator: flutter run
// - macOS: flutter run -d macos
// - Web: flutter run -d chrome
//
// TRY THIS:
// 1. Run on different platforms and compare
// 2. Change seedColor and see it apply everywhere
// 3. Toggle system dark mode - watch app adapt
//
// COMPLETE PROJECT STRUCTURE:
// lib/
//   ├── main.dart              (entry point, platform detection)
//   └── screens/
//       ├── home_screen.dart   (home with drawer)
//       └── counter_screen.dart (interactive counter)
//
// IF STUCK: git checkout step-08-platform-styles
// NEXT: Keep building! Add more screens, features, widgets!
// =============================================================================
