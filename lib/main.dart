import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:myapp/providers/bill_provider.dart';
import 'package:myapp/providers/expense_provider.dart';
import 'package:myapp/providers/property_provider.dart';
import 'package:myapp/providers/rent_provider.dart';
import 'package:myapp/providers/room_provider.dart';
import 'package:myapp/providers/tenant_provider.dart';
import 'package:myapp/providers/utility_provider.dart';
import 'package:myapp/screens/dashboard/dashboard_screen.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => PropertyProvider()),
        ChangeNotifierProvider(create: (context) => TenantProvider()),
        ChangeNotifierProvider(create: (context) => RentProvider()),
        ChangeNotifierProvider(create: (context) => UtilityProvider()),
        ChangeNotifierProvider(create: (context) => BillProvider()),
        ChangeNotifierProvider(create: (context) => ExpenseProvider()),
        ChangeNotifierProvider(create: (context) => RoomProvider()),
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
        home: const DashboardScreen(),
      ),
    );
  }
}
