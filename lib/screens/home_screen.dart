// =============================================================================
// FILE: lib/screens/home_screen.dart
// STEP 6: Navigation with Side Menu (Drawer)
// =============================================================================
// PURPOSE: Learn navigation and the Drawer widget
//
// WHAT WE CHANGED:
// - Added Drawer to Scaffold (side menu)
// - Added ListTile widgets for menu items
// - Demonstrates Scaffold's drawer property
//
// LEARNING GOALS:
// 1. Use Drawer for side navigation
// 2. Create ListTile menu items
// 3. Understand Scaffold's drawer property
// 4. Navigate between screens (set up for Step 7)
//
// DRAWER ANATOMY:
// Drawer                    <- Side menu container
//   └── ListView            <- Scrollable list
//         └── DrawerHeader  <- Top section with app info
//         └── ListTile      <- Menu item 1
//         └── ListTile      <- Menu item 2
//         └── Divider       <- Visual separator
//         └── ListTile      <- Menu item 3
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
        
        // =============================================================================
        // Leading Icon (Hamburger Menu)
        // =============================================================================
        // The leading widget appears at the start of the AppBar (left on LTR)
        // When you add a Drawer to Scaffold, Flutter automatically:
        // 1. Adds a hamburger menu icon here
        // 2. Handles the tap to open/close the drawer
        //
        // LEARN: You don't need to add this manually!
        // Scaffold automatically provides the menu icon when drawer is present.
        // This shows how Flutter widgets work together intelligently.
      ),

      // =============================================================================
      // Drawer - Side Navigation Menu
      // =============================================================================
      // Drawer is a side panel that slides in from the edge.
      // It's the standard navigation pattern in Material Design.
      //
      // COMPARE TO RAILS:
      // - Like a sidebar navigation with links
      // - Usually contains: logo, nav links, user info
      // - Slides in/out on mobile, always visible on desktop
      //
      // LEARN: Drawer is a property of Scaffold
      // Just setting scaffold.drawer = Drawer(...) adds the entire menu system!
      drawer: Drawer(
        // =============================================================================
        // Drawer Child: ListView
        // =============================================================================
        // ListView is a scrollable list of widgets.
        // We use it because the menu might have many items.
        //
        // LEARN: ListView vs Column
        // - Column = fixed list, all items always in memory
        // - ListView = scrollable, recycles items off-screen (better for long lists)
        // - For menus with few items, either works
        child: ListView(
          // Remove default padding so we control spacing ourselves
          padding: EdgeInsets.zero,
          children: [
            // =============================================================================
            // DrawerHeader - Top Section
            // =============================================================================
            // DrawerHeader is a special container for the top of the drawer.
            // Usually contains:
            // - App logo or icon
            // - App name
            // - User info (if logged in)
            //
            // LEARN: This is like the sidebar header in web apps
            // Visual branding + primary navigation context
            DrawerHeader(
              // Decoration controls the header's appearance
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primaryContainer,
              ),
              
              // Child is the content inside the header
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // App icon in a circle
                  CircleAvatar(
                    radius: 32,
                    backgroundColor: Theme.of(context).colorScheme.primary,
                    child: const Icon(
                      Icons.flutter_dash,
                      size: 40,
                      color: Colors.white,
                    ),
                  ),
                  
                  const SizedBox(height: 12),
                  
                  // App name
                  Text(
                    'Teaching App',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      color: Theme.of(context).colorScheme.onPrimaryContainer,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  
                  // App subtitle/description
                  Text(
                    'Learn Flutter step by step',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Theme.of(context).colorScheme.onPrimaryContainer,
                    ),
                  ),
                ],
              ),
            ),
            
            // =============================================================================
            // ListTile - Menu Items
            // =============================================================================
            // ListTile is a Material Design list item.
            // It's designed for rows with:
            // - Leading icon (left)
            // - Title text (middle)
            // - Trailing widget (right, optional)
            //
            // LEARN: ListTile is the standard for menu items
            // It handles touch feedback, accessibility, proper sizing
            // Like <a> tags in a sidebar nav
            
            // Menu Item 1: Home (current screen)
            ListTile(
              // leading = icon on the left
              leading: Icon(
                Icons.home,
                color: Theme.of(context).colorScheme.primary,
              ),
              
              // title = main text
              title: const Text('Home'),
              
              // selected = highlight this item (we're on Home screen)
              selected: true,
              
              // onTap = what happens when user taps this item
              onTap: () {
                // Close the drawer first
                Navigator.pop(context);
                // We're already on Home, so nothing else to do
              },
            ),
            
            // Menu Item 2: Counter (links to second screen)
            ListTile(
              leading: Icon(
                Icons.plus_one,
                color: Theme.of(context).colorScheme.secondary,
              ),
              title: const Text('Counter'),
              
              onTap: () {
                // Close the drawer
                Navigator.pop(context);
                
                // Navigate to Counter screen
                // Navigator.push adds the new screen on top of the stack
                // We'll create CounterScreen in Step 7
                //
                // LEARN: Navigation in Flutter uses a stack
                // push() = add screen to stack (go forward)
                // pop() = remove screen from stack (go back)
                // Like browser history: back/forward through pages
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const Placeholder(
                      child: Text('Counter Screen - Coming in Step 7!'),
                    ),
                  ),
                );
              },
            ),
            
            // Divider between sections
            const Divider(),
            
            // Menu Item 3: Settings
            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text('Settings'),
              onTap: () {
                Navigator.pop(context);
                // TODO: Navigate to Settings screen
              },
            ),
            
            // Menu Item 4: About
            ListTile(
              leading: const Icon(Icons.info),
              title: const Text('About'),
              onTap: () {
                Navigator.pop(context);
                // TODO: Show About dialog
              },
            ),
          ],
        ),
      ),

      // =============================================================================
      // Body - Same as Step 5
      // =============================================================================
      body: Center(
        child: Card(
          elevation: 8,
          margin: const EdgeInsets.all(16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Container(
            width: 300,
            padding: const EdgeInsets.all(32),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primaryContainer.withOpacity(0.3),
              border: Border.all(
                color: Theme.of(context).colorScheme.primary,
                width: 2,
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.flutter_dash,
                  size: 64,
                  color: Theme.of(context).colorScheme.primary,
                ),
                const SizedBox(height: 16),
                Text(
                  'Hello, World!',
                  style: Theme.of(context).textTheme.headlineMedium,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  'Welcome to Flutter!',
                  style: Theme.of(context).textTheme.bodyLarge,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24),
                const Divider(),
                const SizedBox(height: 16),
                Text(
                  'Step 6: Navigation',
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
// CHECKPOINT: Step 6 Complete - Navigation
// =============================================================================
// YOU SHOULD NOW UNDERSTAND:
// ✓ Drawer widget for side navigation
// ✓ ListView for scrollable lists
// ✓ DrawerHeader for menu branding
// ✓ ListTile for menu items
// ✓ Navigator.push() for screen navigation
// ✓ How Scaffold integrates drawer automatically
//
// WIDGETS INTRODUCED:
// - Drawer (side menu container)
// - ListView (scrollable list)
// - DrawerHeader (menu header section)
// - ListTile (menu item row)
// - CircleAvatar (circular image/icon)
// - Placeholder (temporary widget)
//
// KEY CONCEPTS:
// - Drawer slides in from side
// - Scaffold automatically adds hamburger menu
// - Navigator manages screen stack
// - ListTile = standard menu item pattern
//
// TRY THIS:
// 1. Tap the hamburger menu (top-left) to open drawer
// 2. Tap "Counter" to see navigation (shows placeholder)
// 3. Add another ListTile to the menu
// 4. Change the DrawerHeader color
//
// IF STUCK: git checkout step-06-navigation
// NEXT: Step 7 - Create actual Counter screen with + and - buttons
// =============================================================================
