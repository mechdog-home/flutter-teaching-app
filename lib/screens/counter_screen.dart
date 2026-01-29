// =============================================================================
// FILE: lib/screens/counter_screen.dart
// STEP 7: Counter Screen with +/- Buttons
// =============================================================================
// PURPOSE: Learn state management with user interaction
//
// WHAT THIS SCREEN DEMONSTRATES:
// - StatefulWidget with mutable state (the counter value)
// - setState() to update UI when data changes
// - User interaction (button taps)
// - Visual container with interactive elements
//
// LEARNING GOALS:
// 1. Understand how state changes trigger UI updates
// 2. Handle button presses (onPressed callbacks)
// 3. Display dynamic data (the counter)
// 4. Use Row for horizontal layout
// 5. Apply visual styling to buttons
//
// STATE FLOW:
// User taps button → onPressed callback → setState() → counter changes → 
// → build() called again → UI updates with new counter value
// =============================================================================

import 'package:flutter/material.dart';

// =============================================================================
// CounterScreen - A Screen with Changing State
// =============================================================================
// This is a StatefulWidget because the counter value CHANGES.
// Every time the user taps + or -, the number updates.
//
// COMPARE TO RAILS:
// - Like a Rails form with JavaScript that updates values
// - Or a Turbo Frame that refreshes when you click buttons
// - The difference: Flutter rebuilds just this screen, very fast
class CounterScreen extends StatefulWidget {
  const CounterScreen({super.key});

  @override
  State<CounterScreen> createState() => _CounterScreenState();
}

// =============================================================================
// _CounterScreenState - The Mutable State
// =============================================================================
// This class holds the data that can change: the counter value.
// 
// LEARN: State persists across rebuilds
// - When you tap +, the counter increments
// - build() is called again
// - But _counter keeps its value - it doesn't reset to 0!
// - This is because the State object persists, only the UI rebuilds
class _CounterScreenState extends State<CounterScreen> {
  // =============================================================================
  // STATE VARIABLE: The Counter
  // =============================================================================
  // This is the data that changes.
  // Starting value is 0, but it will change when buttons are pressed.
  //
  // LEARN: Instance variables in State classes persist
  // Like @counter in a Rails controller, but it survives across "renders"
  int _counter = 0;

  // =============================================================================
  // METHOD: Increment Counter
  // =============================================================================
  // This method increases the counter by 1.
  //
  // CRITICAL: We wrap the change in setState()
  // setState() tells Flutter: "Data changed, rebuild the UI!"
  // Without setState(), the counter would change but the UI wouldn't update.
  //
  // COMPARE TO RAILS:
  // - Like updating @counter then calling render
  // - Or updating data and broadcasting via Turbo Stream
  // - Flutter is smart: it only rebuilds what changed
  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  // =============================================================================
  // METHOD: Decrement Counter
  // =============================================================================
  // Same as increment, but subtracts 1.
  // Also wrapped in setState() so the UI updates.
  void _decrementCounter() {
    setState(() {
      _counter--;
    });
  }

  // =============================================================================
  // METHOD: Reset Counter
  // =============================================================================
  // Sets the counter back to 0.
  void _resetCounter() {
    setState(() {
      _counter = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    // =============================================================================
    // Scaffold - Screen Structure
    // =============================================================================
    return Scaffold(
      // =============================================================================
      // AppBar with Back Button
      // =============================================================================
      // When you navigate TO this screen (using Navigator.push),
      // Flutter automatically adds a back button to the AppBar.
      // Tapping it calls Navigator.pop() to go back.
      //
      // LEARN: You don't need to add the back button manually!
      // Scaffold + Navigator handle it automatically.
      appBar: AppBar(
        title: const Text('Counter'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        elevation: 4,
      ),

      // =============================================================================
      // Body - Counter Display and Controls
      // =============================================================================
      body: Center(
        child: Card(
          elevation: 8,
          margin: const EdgeInsets.all(16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Container(
            width: 350,
            padding: const EdgeInsets.all(32),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.secondaryContainer.withOpacity(0.3),
              border: Border.all(
                color: Theme.of(context).colorScheme.secondary,
                width: 2,
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            
            // =============================================================================
            // Column Layout - Vertical Arrangement
            // =============================================================================
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Icon at the top
                Icon(
                  Icons.plus_one,
                  size: 64,
                  color: Theme.of(context).colorScheme.secondary,
                ),
                
                const SizedBox(height: 24),
                
                // Label text
                Text(
                  'Current Count',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                
                const SizedBox(height: 16),
                
                // =============================================================================
                // THE COUNTER VALUE - Dynamic Data
                // =============================================================================
                // This Text widget displays $_counter.
                // Every time setState() is called, build() runs again,
                // and this Text shows the new value.
                //
                // LEARN: The $ in '$_counter' is string interpolation
                // It converts the int to a string and inserts it.
                // Like "#{@counter}" in Ruby or ${counter} in JavaScript
                //
                // WHY IT UPDATES:
                // 1. User taps a button
                // 2. Button's onPressed calls _incrementCounter() or _decrementCounter()
                // 3. setState() is called inside those methods
                // 4. Flutter schedules a rebuild
                // 5. build() runs again
                // 6. This Text widget is created again with the new _counter value
                // 7. Flutter detects the change and updates just this part of the UI
                Text(
                  '$_counter',
                  style: Theme.of(context).textTheme.displayLarge?.copyWith(
                    color: Theme.of(context).colorScheme.secondary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                
                const SizedBox(height: 32),
                
                const Divider(),
                
                const SizedBox(height: 24),
                
                // =============================================================================
                // ROW - Horizontal Layout for Buttons
                // =============================================================================
                // Row arranges children horizontally (left to right).
                // Like Column but sideways.
                //
                // ANATOMY:
                // Row(
                //   mainAxisAlignment: MainAxisAlignment.center,  ← horizontal positioning
                //   children: [...]                                ← widgets laid out left-to-right
                // )
                //
                // LEARN: Row vs Column
                // - Row = horizontal (main axis = left-to-right)
                // - Column = vertical (main axis = top-to-bottom)
                // Both use mainAxisAlignment for spacing along their main axis
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // =============================================================================
                    // MINUS BUTTON
                    // =============================================================================
                    // ElevatedButton is a Material Design raised button.
                    // Features:
                    // - Elevated surface (shadow)
                    // - Ripple animation on tap
                    // - Customizable colors and shapes
                    //
                    // COMPARE TO HTML/CSS:
                    // - Like <button class="btn btn-primary">
                    // - Has hover, active, focus states built-in
                    ElevatedButton.icon(
                      // onPressed is called when button is tapped
                      // We pass our _decrementCounter method
                      onPressed: _decrementCounter,
                      
                      // icon shows at the start of the button
                      icon: const Icon(Icons.remove),
                      
                      // label is the button text
                      label: const Text('Minus'),
                      
                      // style customizes the button appearance
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Theme.of(context).colorScheme.errorContainer,
                        foregroundColor: Theme.of(context).colorScheme.onErrorContainer,
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                      ),
                    ),
                    
                    const SizedBox(width: 16),
                    
                    // =============================================================================
                    // RESET BUTTON
                    // =============================================================================
                    // OutlinedButton is a button with an outline (no fill).
                    // Good for secondary actions.
                    OutlinedButton.icon(
                      onPressed: _resetCounter,
                      icon: const Icon(Icons.refresh),
                      label: const Text('Reset'),
                    ),
                    
                    const SizedBox(width: 16),
                    
                    // =============================================================================
                    // PLUS BUTTON
                    // =============================================================================
                    ElevatedButton.icon(
                      onPressed: _incrementCounter,
                      icon: const Icon(Icons.add),
                      label: const Text('Plus'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
                        foregroundColor: Theme.of(context).colorScheme.onPrimaryContainer,
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                      ),
                    ),
                  ],
                ),
                
                const SizedBox(height: 24),
                
                // Footer text
                Text(
                  'Step 7: Interactive State',
                  style: Theme.of(context).textTheme.labelMedium,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// =============================================================================
// CHECKPOINT: Step 7 Complete - Counter with +/- Buttons
// =============================================================================
// YOU SHOULD NOW UNDERSTAND:
// ✓ How StatefulWidget holds mutable data
// ✓ setState() triggers UI updates
// ✓ User interaction (button onPressed callbacks)
// ✓ String interpolation ($_counter)
// ✓ Row widget for horizontal layout
// ✓ Different button types (ElevatedButton, OutlinedButton)
//
// WIDGETS INTRODUCED:
// - ElevatedButton.icon (raised button with icon)
// - OutlinedButton.icon (outlined button with icon)
// - Row (horizontal layout)
//
// KEY CONCEPTS:
// - State persists across rebuilds
// - setState() is the signal to rebuild
// - Buttons have onPressed callbacks
// - Row arranges children horizontally
// - Theme colors for consistency
//
// STATE MANAGEMENT FLOW:
// 1. User taps button
// 2. onPressed callback fires
// 3. Method calls setState()
// 4. Counter value changes inside setState()
// 5. Flutter schedules rebuild
// 6. build() runs with new counter value
// 7. UI updates to show new number
//
// TRY THIS:
// 1. Tap + and - buttons - watch counter change
// 2. Tap Reset to set back to 0
// 3. Add a "Add 10" button that adds 10 at once
// 4. Change button colors using style parameter
//
// IF STUCK: git checkout step-07-counter
// NEXT: Step 8 - Platform-specific styling (iOS vs Android vs Desktop)
// =============================================================================
