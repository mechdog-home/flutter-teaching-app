// =============================================================================
// FILE: lib/screens/home_screen.dart
// STEP 5: Hello World in a Box
// =============================================================================
// PURPOSE: Learn visual containers - Card, Container, and padding
//
// WHAT WE CHANGED:
// - Wrapped content in a Card widget
// - Added Container for custom styling
// - Added Padding for internal spacing
// - Used BoxDecoration for borders and shadows
//
// LEARNING GOALS:
// 1. Understand Card widget (Material Design container)
// 2. Use Container for custom styling
// 3. Apply Padding widget for internal spacing
// 4. See how widgets nest to create layouts
//
// WIDGET HIERARCHY (what we're building):
// Card                    <- Outer container (Material Design card)
//   └── Container         <- Custom styling (size, background)
//         └── Padding     <- Internal spacing
//               └── Column <- Content layout
//                     └── [Text, SizedBox, Text]
// =============================================================================

import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Teaching App'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        elevation: 4,
      ),

      // =============================================================================
      // Body with Card Container
      // =============================================================================
      body: Center(
        // =============================================================================
        // Card - Material Design Container
        // =============================================================================
        // Card is a Material Design component that provides:
        // - Elevated surface (shadow underneath)
        // - Rounded corners (border radius)
        // - Default background color from theme
        // - Visual separation from background
        //
        // COMPARE TO RAILS/CSS:
        // - Like a Bootstrap card or Tailwind card
        // - class="card shadow rounded"
        //
        // LEARN: Card is a convenience wrapper
        // You could build the same thing with Container + BoxDecoration,
        // but Card gives you Material Design defaults.
        child: Card(
          // =============================================================================
          // Card Properties
          // =============================================================================
          // elevation = shadow depth (0 = flat, 4 = standard, 8 = floating)
          // Higher elevation = more prominent shadow
          elevation: 8,
          
          // margin = space AROUND the card (external spacing)
          // EdgeInsets.all(16) = 16 pixels on all sides
          // Like CSS: margin: 16px;
          margin: const EdgeInsets.all(16),
          
          // shape = border shape
          // RoundedRectangleBorder gives rounded corners
          // StadiumBorder would give pill shape
          // CircleBorder would give a circle
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),  // 16px radius corners
          ),
          
          // =============================================================================
          // Child: The Content Inside the Card
          // =============================================================================
          // Card takes ONE child widget.
          // We use Container to add custom styling and sizing.
          child: Container(
            // =============================================================================
            // Container - The Swiss Army Knife of Widgets
            // =============================================================================
            // Container can do ALMOST anything:
            // - Set size (width, height)
            // - Add padding (internal spacing)
            // - Add margin (external spacing)
            // - Set background color
            // - Add borders
            // - Add shadows
            // - Clip content
            // - Transform (rotate, scale)
            //
            // LEARN: Container is powerful but heavier than specific widgets
            // Use specific widgets when possible:
            // - Padding widget instead of Container(padding: ...)
            // - Center widget instead of Container(alignment: Alignment.center)
            // But Container is great when you need multiple properties.
            
            // Width and height
            // We set a minimum width so the card looks good even with short text
            // double.infinity would stretch to fill available space
            width: 300,  // Fixed width in logical pixels
            
            // =============================================================================
            // Padding - Internal Spacing
            // =============================================================================
            // padding = space INSIDE the container (around the content)
            // Like CSS: padding: 32px;
            //
            // EdgeInsets variations:
            // - EdgeInsets.all(16)       = same on all sides
            // - EdgeInsets.only(left: 8) = only specific sides
            // - EdgeInsets.symmetric(horizontal: 16, vertical: 8)
            // - EdgeInsets.fromLTRB(16, 8, 16, 8) = left, top, right, bottom
            padding: const EdgeInsets.all(32),
            
            // =============================================================================
            // BoxDecoration - Advanced Styling
            // =============================================================================
            // BoxDecoration lets you customize the container's appearance:
            // - color: background color
            // - border: outline border
            // - borderRadius: rounded corners
            // - boxShadow: drop shadows
            // - gradient: color gradients
            // - image: background image
            //
            // LEARN: decoration is how you add visual styling in Flutter
            // It's like the style attribute in HTML/CSS
            decoration: BoxDecoration(
              // Background color with transparency
              // Colors.blue.withOpacity(0.1) = 10% opacity blue
              // This creates a subtle tinted background
              color: Theme.of(context).colorScheme.primaryContainer.withOpacity(0.3),
              
              // Border around the container
              border: Border.all(
                color: Theme.of(context).colorScheme.primary,
                width: 2,
              ),
              
              // Rounded corners inside the container
              // (Card has rounded corners outside, this rounds the inner content)
              borderRadius: BorderRadius.circular(12),
            ),
            
            // =============================================================================
            // Child: The Actual Content
            // =============================================================================
            // This is the Column with our text widgets.
            // It's nested inside: Card → Container → [Padding is implicit in padding property]
            child: Column(
              // mainAxisSize controls how much space Column takes
              // .min = only take space needed for children
              // .max = expand to fill available space (default)
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // =============================================================================
                // Icon - Visual Element
                // =============================================================================
                // Added an icon to make the card more interesting
                // Icons.flutter_dash is the Flutter mascot icon
                Icon(
                  Icons.flutter_dash,
                  size: 64,
                  color: Theme.of(context).colorScheme.primary,
                ),
                
                const SizedBox(height: 16),
                
                // Heading text
                Text(
                  'Hello, World!',
                  style: Theme.of(context).textTheme.headlineMedium,
                  textAlign: TextAlign.center,
                ),
                
                const SizedBox(height: 8),
                
                // Subtitle text
                Text(
                  'Welcome to Flutter!',
                  style: Theme.of(context).textTheme.bodyLarge,
                  textAlign: TextAlign.center,
                ),
                
                const SizedBox(height: 24),
                
                // =============================================================================
                // Divider - Visual Separator
                // =============================================================================
                // Divider creates a horizontal line
                // Like <hr> in HTML
                const Divider(),
                
                const SizedBox(height: 16),
                
                // Footer text
                Text(
                  'Step 5: Card & Container',
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    color: Theme.of(context).colorScheme.secondary,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.add),
      ),
    );
  }
}

// =============================================================================
// CHECKPOINT: Step 5 Complete - Box Layout
// =============================================================================
// YOU SHOULD NOW UNDERSTAND:
// ✓ Card widget for elevated containers
// ✓ Container for custom sizing and styling
// ✓ Padding (internal spacing) vs Margin (external spacing)
// ✓ BoxDecoration for borders, colors, and advanced styling
// ✓ How widgets nest to create complex layouts
//
// WIDGETS INTRODUCED:
// - Card (Material Design container with shadow)
// - Container (swiss army knife widget)
// - Padding (spacing widget - also a property)
// - Icon (visual symbol)
// - Divider (horizontal separator)
//
// KEY CONCEPTS:
// - Widgets nest inside each other (parent → child)
// - Card provides Material Design defaults
// - Container is powerful but specific widgets are preferred
// - EdgeInsets controls spacing
//
// TRY THIS:
// 1. Change elevation to 0 (flat) or 16 (very raised)
// 2. Change Card margin to EdgeInsets.all(32)
// 3. Change Container color to Colors.green.withOpacity(0.2)
// 4. Change borderRadius to BorderRadius.circular(32) for rounder corners
//
// IF STUCK: git checkout step-05-box-layout
// NEXT: Step 6 - Add navigation with menu
// =============================================================================
