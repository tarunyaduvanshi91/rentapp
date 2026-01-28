import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:myapp/home_page.dart';
import 'package:myapp/providers/property_provider.dart'; // Import PropertyProvider
import 'package:myapp/providers/room_provider.dart';
import 'package:provider/provider.dart';
import 'package:myapp/database/database_helper.dart'; // Import database_helper.dart

void main() async { // Make main function async
  WidgetsFlutterBinding.ensureInitialized(); // Ensure Flutter binding is initialized
  await DatabaseHelper.instance.database; // Initialize the database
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