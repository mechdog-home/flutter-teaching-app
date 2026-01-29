// =============================================================================
// FILE: lib/main.dart
// PURPOSE: Entry point for the Flutter application
// 
// LEARNING NOTES:
// - This is where the app starts execution - like the main entrance to a building
// - Every Flutter app MUST have a main.dart file (or you tell it otherwise)
// - The `main()` function is required in EVERY Dart program (not just Flutter)
// - We call `runApp()` which tells Flutter: "Start rendering to the screen now!"
//
// COMPARE TO RAILS:
// - Like config/application.rb + config/routes.rb combined
// - It's where the app boots and gets configured
// - The entry point that starts everything
//
// ANATOMY OF A FLUTTER APP STARTUP:
// 1. main() is called by the operating system
// 2. main() calls runApp()
// 3. runApp() takes a Widget (MyApp) and renders it
// 4. MyApp builds the widget tree (all UI components)
// 5. Flutter displays the widget tree on screen
// =============================================================================

// =============================================================================
// IMPORTS
// =============================================================================
// Flutter's Material Design library - provides pre-built UI components
// This is like importing Bootstrap in Rails - gives you buttons, cards, etc.
// Material Design is Google's design system (you see it on Android phones)
//
// DECISION: Why Material Design?
// - It's the most common Flutter UI library
// - Has great documentation
// - Works on all platforms (iOS, Android, Web, Desktop)
// - Alternative: Cupertino (for iOS-style apps)
//
// LEARN: In Flutter, you import packages with 'package:' prefix
// The flutter/material.dart file is part of the Flutter SDK itself
// =============================================================================
import 'package:flutter/material.dart';

// =============================================================================
// MAIN ENTRY POINT
// =============================================================================
// The main() function is where ALL Dart programs start.
// The name MUST be 'main' - the Dart runtime looks for this specifically.
//
// LEARN: void means "this function doesn't return anything"
// It's like a Rails controller action that renders without returning data
//
// WHY THIS RUNS FIRST:
// - When you type 'flutter run', the Flutter tool compiles your Dart code
// - It creates an app package for your platform (iOS/Android/etc)
// - That package knows to call main() when the app launches
// - This is similar to how Rails' bin/rails server starts the Rails app
// =============================================================================
void main() {
  // runApp() is a Flutter function that "inflates" the widget tree
  // and attaches it to the screen. Think of it like Rails' server startup.
  //
  // LEARN: const means "this object never changes" - helps Flutter optimize
  // Using const is like freeze in Ruby - makes the object immutable
  //
  // WHAT IS MyApp?
  // - MyApp is a Widget (defined below) - the root of your app
  // - It's like the ApplicationController in Rails - everything inherits from it
  // - All other widgets live "inside" MyApp
  runApp(const MyApp());
}

// =============================================================================
// MyApp WIDGET - The Root of Your Application
// =============================================================================
// This class defines your entire application.
// 
// ANATOMY OF THIS CLASS:
// class MyApp extends StatelessWidget
//   ^^^^^^^   ^^^^^^^  ^^^^^^^^^^^^^^^
//   Name      Extends  Parent class (what type of widget)
//
// LEARN: extends means "this class inherits from..."
// Like class MyApp < StatelessWidget in Ruby
//
// WHAT IS StatelessWidget?
// - A widget that NEVER changes after it's built
// - "Stateless" = no internal data that can change
// - Like a Rails view with no instance variables (@user, @posts, etc.)
// - The UI is static once rendered
//
// COMPARE TO StatefulWidget:
// - StatefulWidget CAN change (has internal data/state)
// - Like a Rails view WITH @variables that update
// - We'll see this later in MyHomePage
//
// DECISION TREE: When to use StatelessWidget vs StatefulWidget:
// - Use StatelessWidget when:
//   ✓ Displaying static content
//   ✓ The UI never needs to update
//   ✓ No user interaction changes the display
//
// - Use StatefulWidget when:
//   ✓ User interactions change the UI (buttons, forms)
//   ✓ Data changes over time (timers, animations)
//   ✓ You need to remember something between builds
// =============================================================================
class MyApp extends StatelessWidget {
  // =============================================================================
  // CONSTRUCTOR
  // =============================================================================
  // This is how you create an instance of MyApp.
  // 
  // const MyApp({super.key})
  //   ^^^^^    ^^^^^^^^^^^^
  //   Compile-time constant  Constructor parameters
  //
  // LEARN: super.key passes the 'key' parameter to the parent (StatelessWidget)
// Keys help Flutter identify widgets when rebuilding - like IDs in HTML
  // For now, don't worry about keys - Flutter handles them automatically
  //
  // WHY const CONSTRUCTOR?
  // - Allows Flutter to reuse the same widget instance
  // - Better performance - like memoization in Rails
  // - The const tells Flutter: "This widget never changes, cache it!"
  const MyApp({super.key});

  // =============================================================================
  // BUILD METHOD - Where the UI is Created
  // =============================================================================
  // This method is called automatically by Flutter when it needs to render.
  // It's like the render() method in Rails views.
  //
  // LEARN: @override means "I'm replacing the parent's method"
  // StatelessWidget has a build() method - we're providing our own
  // Like overriding a method in Ruby inheritance
  //
  // WHAT IS BuildContext?
  // - context contains information about WHERE this widget is in the tree
  // - Like knowing which controller/action you're in within a Rails view
  // - Used to look up theme, navigation, media queries (screen size)
  // - You'll use context a LOT in Flutter
  //
  // LEARN: Widget is the return type
  // Every build() method must return a Widget (or something that IS a Widget)
  // This is the widget tree - widgets nested inside widgets
  @override
  Widget build(BuildContext context) {
    // =============================================================================
    // RETURNING THE WIDGET TREE
    // =============================================================================
    // We return MaterialApp - the ROOT widget that configures the entire app.
    //
    // ANATOMY OF MaterialApp:
    // MaterialApp(
    //   title: 'Flutter Demo',           <- App title (shown in task switcher)
    //   theme: ThemeData(...),           <- Visual styling (colors, fonts)
    //   home: const MyHomePage(...),     <- The first screen to show
    // )
    //
    // LEARN: MaterialApp is like the Application layout in Rails
    // It wraps ALL your screens with:
    // - Theme (colors, fonts)
    // - Navigation system
    // - Material Design defaults
    // - Localization support
    //
    // COMPARE TO RAILS:
    // - MaterialApp = layouts/application.html.erb
    // - title = <title> tag
    // - theme = application.css variables
    // - home = root route (config/routes.rb root 'pages#home')
    // =============================================================================
    return MaterialApp(
      // The title appears in:
      // - Android: Recent apps screen
      // - Web: Browser tab title
      // - Desktop: Window title bar
      title: 'Flutter Demo',
      
      // =============================================================================
      // THEME CONFIGURATION
      // =============================================================================
      // ThemeData defines the visual appearance of your app.
      // It's like your CSS variables in Rails.
      //
      // LEARN: ThemeData.fromSeed() creates a color scheme from ONE color
      // Flutter automatically generates light/dark variants, accents, etc.
      // Like SCSS color functions: darken($primary, 10%)
      //
      // TRY THIS:
      // Change seedColor: Colors.deepPurple to Colors.green
      // Press 'r' in terminal (hot reload) - watch the app change color instantly!
      //
      // LEARN: Hot Reload preserves app state
      // The counter won't reset to 0 - it keeps its value!
      // This is like Turbo morphing in Rails - updates without full refresh
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      
      // =============================================================================
      // HOME SCREEN
      // =============================================================================
      // The 'home' property defines which screen shows first.
      //
      // LEARN: MyHomePage is a StatefulWidget (defined below)
      // We pass 'title' as a parameter - like passing locals to a Rails partial
      //
      // COMPARE TO RAILS:
      // - home = root route in config/routes.rb
      // - MyHomePage = controller action that renders the view
      // - title: parameter = params passed to controller
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

// =============================================================================
// MyHomePage WIDGET - A Stateful Widget with Changing Data
// =============================================================================
// This is a StatefulWidget - it CAN change over time.
// 
// LEARN: StatefulWidget has TWO classes:
// 1. MyHomePage - the widget itself (configuration, immutable)
// 2. _MyHomePageState - the state object (mutable data, can change)
//
// WHY TWO CLASSES?
// - Flutter separates "what to show" (widget) from "the data" (state)
// - Widgets are lightweight and cheap to rebuild
// - State objects are expensive and persist between rebuilds
// - Like separating Rails view from controller instance variables
//
// ANATOMY OF StatefulWidget:
// class MyHomePage extends StatefulWidget {
//   const MyHomePage({super.key, required this.title});  <- Constructor
//   final String title;                                   <- Immutable data
//   @override
//   State<MyHomePage> createState() => _MyHomePageState(); <- Creates state object
// }
//
// LEARN: final means "can only be set once" (but not necessarily at compile time)
// Like attr_reader in Ruby - you can set it in constructor, then it's read-only
//
// LEARN: required means "this parameter MUST be provided"
// Like required keyword arguments in Ruby: def my_method(title:)
// Without required, parameters are optional
// =============================================================================
class MyHomePage extends StatefulWidget {
  // Constructor with named parameter 'title'
  // The 'required' keyword means callers MUST provide this
  const MyHomePage({super.key, required this.title});

  // final = immutable after construction
  // This is configuration data that doesn't change
  final String title;

  // createState() returns the State object that holds mutable data
  // The underscore (_) makes it private to this file
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

// =============================================================================
// _MyHomePageState - The Mutable State Object
// =============================================================================
// The underscore (_) prefix means "private to this file"
// Other files cannot see or use _MyHomePageState
//
// LEARN: State<MyHomePage> means "this state belongs to MyHomePage widget"
// It's like the controller in Rails - holds the data for the view
//
// WHAT GOES IN STATE?
// - Data that changes (counters, form inputs, loading states)
// - Business logic (methods that modify data)
// - References to external resources (API clients, databases)
//
// WHAT DOESN'T GO IN STATE?
// - Configuration (use widget.property for that)
// - Pure functions (can be static methods or separate classes)
// =============================================================================
class _MyHomePageState extends State<MyHomePage> {
  // =============================================================================
  // STATE VARIABLES
  // =============================================================================
  // These are instance variables - they persist between builds.
  // The underscore (_) prefix means "private to this class"
  //
  // LEARN: int _counter = 0;
  //   ^^^   ^^^^^^^^   ^
  //   Type  Name       Initial value
  //
  // Dart is strongly typed (like TypeScript or Ruby 3 with types)
  // int means "integer" - whole numbers only
  //
  // COMPARE TO RAILS:
  // Like @counter = 0 in a controller action
  // But it persists across renders (hot reload preserves it!)
  int _counter = 0;

  // =============================================================================
  // METHOD: _incrementCounter
  // =============================================================================
  // This method increases the counter by 1.
  //
  // LEARN: void means "returns nothing"
  // The underscore (_) means "private method"
  //
  // CRITICAL CONCEPT: setState()
  // setState() tells Flutter: "The data changed, please rebuild the UI!"
  // Without setState(), Flutter won't know to update the screen.
  //
  // COMPARE TO RAILS:
  // - Like updating @counter and calling render
  // - But Flutter is smarter - it only rebuilds what changed
  // - Like Turbo Stream updating just one part of the page
  //
  // WHY THE CALLBACK?
  // setState(() { ... }) runs the code inside, then schedules a rebuild
  // The callback pattern lets Flutter track what changed
  void _incrementCounter() {
    setState(() {
      // This is where we change the state
      // After this runs, Flutter will call build() again
      _counter++;
    });
  }

  // =============================================================================
  // BUILD METHOD - Creating the UI
  // =============================================================================
  // This method is called:
  // 1. When the widget is first created
  // 2. Every time setState() is called
  // 3. When parent rebuilds (rarely in this simple app)
  //
  // LEARN: Build can be called MANY times
  // Keep build() fast - don't do heavy work here!
  // Heavy work = database queries, API calls, file I/O
  // Do heavy work in initState() or async methods, store results in state
  //
  // COMPARE TO RAILS:
  // - Like a Rails view (ERB/Slim)
  // - Returns the UI structure (not HTML, but widget tree)
  // - Rebuilds when @variables change (via setState)
  @override
  Widget build(BuildContext context) {
    // =============================================================================
    // Scaffold - The Basic Screen Structure
    // =============================================================================
    // Scaffold provides the standard app structure:
    // - AppBar at the top
    // - Body content in the middle
    // - FloatingActionButton (optional)
    // - Drawer (side menu, optional)
    // - Bottom navigation (optional)
    //
    // LEARN: Scaffold is like a Rails layout
    // It gives you the standard "chrome" around your content
    // You can customize all parts or omit them
    //
    // COMPARE TO RAILS:
    // - Scaffold = layouts/application.html.erb structure
    // - appBar = navbar/header
    // - body = yield
    // - floatingActionButton = floating action (like a "New" button)
    return Scaffold(
      // =============================================================================
      // AppBar - The Top Navigation Bar
      // =============================================================================
      // AppBar appears at the top of the screen.
      // It's like the header/navbar in web apps.
      appBar: AppBar(
        // backgroundColor uses the theme's inversePrimary color
        // inversePrimary = good contrast against the primary color
        // Like using a complementary color in CSS
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        
        // Text widget displays... text!
        // widget.title accesses the title from MyHomePage
        // 'widget' is a special property in State classes
        title: Text(widget.title),
      ),
      
      // =============================================================================
      // BODY - Main Content Area
      // =============================================================================
      // The body is where your main content goes.
      // It's like the main content area in a Rails view.
      body: Center(
        // Center is a layout widget that centers its child
        // It's like text-align: center in CSS
        //
        // LEARN: Layout widgets (like Center, Column, Row) don't draw anything
        // They just position their children
        // Like <div style="display: flex; justify-content: center">
        child: Column(
          // Column arranges children vertically (top to bottom)
          // Like flex-direction: column in CSS
          //
          // LEARN: mainAxisAlignment controls spacing along the main axis
          // For Column, main axis = vertical
          // For Row, main axis = horizontal
          // Like justify-content in flexbox
          mainAxisAlignment: MainAxisAlignment.center,
          
          // children is a list of widgets to display
          // In Column, they're stacked vertically
          children: [
            // Text widget displays static text
            // 'const' because this text never changes
            const Text('You have pushed the button this many times:'),
            
            // Text widget displaying the counter value
            // NOT const because it changes when _counter changes
            //
            // '$_counter' is string interpolation
            // Like "#{@counter}" in Ruby
            // The $ sign before the variable name inserts its value
            Text(
              '$_counter',
              // style applies text styling from the theme
              // headlineMedium = large heading text
              // Like h2 or .text-xl in CSS
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
      ),
      
      // =============================================================================
      // FLOATING ACTION BUTTON (FAB)
      // =============================================================================
      // FAB is a circular button that floats above the content.
      // It's meant for the PRIMARY action on the screen.
      //
      // LEARN: FloatingActionButton is a Material Design component
      // Positioned bottom-right by default
      // Should be the most common/important action
      //
      // COMPARE TO RAILS:
      // Like a prominent "New" or "Create" button
      // Position: fixed; bottom: 20px; right: 20px in CSS
      floatingActionButton: FloatingActionButton(
        // onPressed is the callback when button is tapped
        // We pass our _incrementCounter method
        // Like onclick in JavaScript or data-action in Stimulus
        onPressed: _incrementCounter,
        
        // tooltip shows on long-press (accessibility feature)
        // Also read by screen readers
        tooltip: 'Increment',
        
        // child is the widget inside the button
        // Icon widget displays a Material icon
        // Icons.add = the + symbol
        child: const Icon(Icons.add),
      ),
    );
  }
}

// =============================================================================
// CHECKPOINT: Step 2 Complete - Initial Comments
// =============================================================================
// YOU SHOULD NOW UNDERSTAND:
// ✓ How a Flutter app starts (main() → runApp())
// ✓ Difference between StatelessWidget and StatefulWidget
// ✓ How build() creates the UI
// ✓ How setState() triggers UI updates
// ✓ Basic widget structure (MaterialApp → Scaffold → body)
// ✓ How layout widgets work (Center, Column)
//
// KEY CONCEPTS REMEMBER:
// - Widgets are immutable - to change UI, rebuild with new data
// - setState() is the signal to rebuild
// - BuildContext provides theme/navigation info
// - Scaffold gives standard app structure
//
// TRY THIS:
// 1. Change the seedColor in MaterialApp to Colors.green
// 2. Change the title text
// 3. Add another Text widget to the Column
// 4. Change mainAxisAlignment to MainAxisAlignment.start or .end
//
// IF STUCK: git checkout step-02-comments to see this version
// NEXT: Step 3 - We'll simplify and focus on Material Design basics
// =============================================================================
