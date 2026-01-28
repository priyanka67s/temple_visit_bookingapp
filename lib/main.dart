import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:temple_visit_booking_app/features/bookings/presentations/providers/booking_provider.dart';
import 'app/app.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => BookingProvider()),
      ],
      child: MaterialApp(
        title: 'Temple Visit Booking',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primarySwatch: Colors.blue,
          fontFamily: 'Inter',
          useMaterial3: true,
        ),
        home: const App(),
      ),
    );
  }
}