import 'package:material_ui/material_ui.dart';
import 'router.dart';

// MaterialApp.router uses the route table from router.dart
void main() => runApp(
      MaterialApp.router(
        title: 'Campus App',
        // light theme from a seed color
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        ),
        // dark version of the same color, needs Brightness.dark
        darkTheme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.indigo,
            brightness: Brightness.dark,
          ),
        ),
        themeMode: ThemeMode.dark, // follows the device light/dark setting
        routerConfig: router,
      ),
    );
