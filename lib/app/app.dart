import 'package:flutter/material.dart';
import 'package:temple_visit_booking_app/features/bookings/presentations/screens/booking_initiation_screen.dart';


class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Temple Visit Booking'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: const BookingInitiationScreen(),
    );
  }
}