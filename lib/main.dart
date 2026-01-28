import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:myapp/home_page.dart';
import 'package:myapp/providers/property_provider.dart'; // Import PropertyProvider
import 'package:myapp/providers/room_provider.dart';
import 'package:provider/provider.dart';
import 'package:myapp/database/database_helper.dart'; // Import database_helper.dart
import 'package:flutter/foundation.dart'; // For kIsWeb
import 'package:sqflite_common_ffi_web/sqflite_ffi_web.dart'; // For databaseFactoryFfiWeb
import 'package:sqflite_common_ffi/sqflite_ffi.dart'; // For sqfliteFfiInit
import 'package:sqflite_common/sqflite_dev.dart'; // For databaseFactory (if not already imported)

void main() async { // Make main function async
  WidgetsFlutterBinding.ensureInitialized(); // Ensure Flutter binding is initialized
  if (kIsWeb) {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfiWeb;
  }
  try {
    await DatabaseHelper.instance.database; // Initialize the database
  } catch (e, s) {
    print('Database initialization error: $e');
    print('Stack trace: $s');
    // You might want to show an error dialog or a loading error screen here
  }
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider( // Use MultiProvider for multiple providers
      providers: [
        ChangeNotifierProvider(create: (context) => RoomProvider()),
        ChangeNotifierProvider(create: (context) => PropertyProvider()), // Add PropertyProvider
      ],
      child: MaterialApp(
        title: 'RentGet',
        theme: ThemeData(
          primarySwatch: Colors.deepPurple,
          textTheme: GoogleFonts.latoTextTheme(
            Theme.of(context).textTheme,
          ),
          visualDensity: VisualDensity.adaptivePlatformDensity,
        ),
        home: const HomePage(),
      ),
    );
  }
}