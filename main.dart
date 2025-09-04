import 'package:flutter/material.dart'; // *

/* The purpose of this syntax is to import the flutter material design library
widgets and tools for building a material design UI(google design system)

import - is a dart keyword to include external libraries

package: flutter/material.dart - refers to the material design package include
w/ flutter, containing projects.

This is essential for building Flutter Apps w/ a standard UI
 */

void main() {
  runApp(const MyApp()); // *
}

/*
The entry point of the flutter app

void main() - main function, the starting point of any dart program.

runApp() - is flutter function that initialize the app and attache the root
widget (MyApp) to the screen

const myApp() - creates an instances of myApp class, marked as a constant
 */

class MyApp extends StatelessWidget { // *
  const MyApp({super.key}); // *

  @override //indicate this method the "build" method from StatelessWidget

  Widget build(BuildContext context) {
    return MaterialApp(

      title: "Goyo Ang Batang Heneral", // *
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ), //ThemeData
      home: const MyHomePage(),
    ); //MaterialApp
  }
}

class MyHomePage extends StatelessWidget {
  // *
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Goyo Ang Batang Heneral Poster"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.network(
              'https://i.ytimg.com/vi/tiQnXS6wgdY/maxresdefault.jpg',
              width: 500,
              height: 500,
            ),
            Text(
              'Currently Streaming: Goyo Ang Batang Heneral',
              style: TextStyle(fontSize: 24),
            ),
          ],
        ),
      ),
    );
  }
}


/*
define as a root widget or main container

class MyApp - declares custom class that extends StatelessWidget

statelessWidget - it is a flutter base class for widgets that don't -
change state (static UI)

const MyApp({super.key}) - constructor. w/ super.key passing an optional "key"
parameter to the parent StatelessWidget

keys are used to identify the widgets uniquely.

const = ensure that the constructor creates a immutable instance.
--------------------------------------------------------------------------------

Widget build(BuildContext context) - provide contextual information about widgets
position in the widget tree

MaterialApp - flutter widget that sets up the app core structure, include
navigation, theme, home screen.

title: "Goyo: Ang Batang Heneral", - sets the app title, visible on the device task switcher

theme:
*/
