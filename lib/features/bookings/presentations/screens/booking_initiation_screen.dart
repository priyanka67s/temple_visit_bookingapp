import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:temple_visit_booking_app/features/bookings/presentations/providers/booking_provider.dart';
import 'package:temple_visit_booking_app/features/shared/widgets/custom_button.dart';
import 'visitor_details_screen.dart';

class BookingInitiationScreen extends StatefulWidget {
  const BookingInitiationScreen({super.key});

  @override
  State<BookingInitiationScreen> createState() => _BookingInitiationScreenState();
}

class _BookingInitiationScreenState extends State<BookingInitiationScreen> {
  final List<String> timeSlots = ['Morning (6 AM - 12 PM)', 'Afternoon (12 PM - 4 PM)', 'Evening (4 PM - 8 PM)'];

  @override
  Widget build(BuildContext context) {
    final bookingProvider = Provider.of<BookingProvider>(context);
    
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Temple Info Card
          Card(
            elevation: 3,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 60,
                        height: 60,
                        decoration: BoxDecoration(
                          color: Colors.deepPurple.shade100,
                          borderRadius: BorderRadius.circular(10),
                          image: const DecorationImage(
                            image: AssetImage('assets/temple_icon.png'),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              bookingProvider.templeName,
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Colors.deepPurple,
                              ),
                            ),
                            const SizedBox(height: 4),
                            const Text(
                              'Tirupati, Andhra Pradesh',
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Book your visit to experience divine serenity and architectural marvel',
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
          ),
          
          const SizedBox(height: 32),
          
          // Date Selection
          const Text(
            'Select Visit Date',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          GestureDetector(
            onTap: () => _selectDate(context),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                children: [
                  const Icon(Icons.calendar_today, color: Colors.deepPurple),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      bookingProvider.selectedDate != null
                          ? '${bookingProvider.selectedDate!.day}/${bookingProvider.selectedDate!.month}/${bookingProvider.selectedDate!.year}'
                          : 'Tap to select date',
                      style: TextStyle(
                        fontSize: 16,
                        color: bookingProvider.selectedDate != null
                            ? Colors.black
                            : Colors.grey,
                      ),
                    ),
                  ),
                  const Icon(Icons.arrow_drop_down, color: Colors.grey),
                ],
              ),
            ),
          ),
          
          const SizedBox(height: 24),
          
          // Time Slot Selection
          const Text(
            'Select Time Slot',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: timeSlots.map((slot) {
              final isSelected = bookingProvider.selectedTimeSlot == slot;
              return ChoiceChip(
                label: Text(slot),
                selected: isSelected,
                onSelected: (selected) {
                  if (selected) {
                    bookingProvider.setSelectedTimeSlot(slot);
                  } else {
                    bookingProvider.setSelectedTimeSlot('');
                  }
                },
                selectedColor: Colors.deepPurple,
                backgroundColor: Colors.grey.shade200,
                labelStyle: TextStyle(
                  color: isSelected ? Colors.white : Colors.black,
                ),
              );
            }).toList(),
          ),
          
          const SizedBox(height: 24),
          
          // Number of Visitors
          const Text(
            'Number of Visitors',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              IconButton(
                onPressed: () {
                  if (bookingProvider.visitorCount > 1) {
                    bookingProvider.setVisitorCount(bookingProvider.visitorCount - 1);
                  }
                },
                icon: const Icon(Icons.remove_circle_outline),
                color: Colors.deepPurple,
              ),
              Container(
                width: 60,
                padding: const EdgeInsets.symmetric(vertical: 8),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade300),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  bookingProvider.visitorCount.toString(),
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 18),
                ),
              ),
              IconButton(
                onPressed: () {
                  if (bookingProvider.visitorCount < 10) {
                    bookingProvider.setVisitorCount(bookingProvider.visitorCount + 1);
                  }
                },
                icon: const Icon(Icons.add_circle_outline),
                color: Colors.deepPurple,
              ),
              const SizedBox(width: 16),
              const Expanded(
                child: Text(
                  'Max 10 visitors per booking',
                  style: TextStyle(color: Colors.grey),
                ),
              ),
            ],
          ),
          
          const SizedBox(height: 40),
          
          // Proceed Button
          CustomButton(
            text: 'Proceed to Visitor Details',
            onPressed: bookingProvider.validateBookingDetails()
                ? () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const VisitorDetailsScreen(),
                      ),
                    );
                  }
                : null,
          ),
          
          const SizedBox(height: 20),
          
          // Info Box
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.blue.shade50,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Colors.blue.shade100),
            ),
            child: Row(
              children: [
                const Icon(Icons.info_outline, color: Colors.blue),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Please bring original ID proof at the time of visit',
                    style: TextStyle(
                      color: Colors.blue.shade800,
                      fontSize: 14,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
  
  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 90)),
    );
    
    if (picked != null) {
      Provider.of<BookingProvider>(context, listen: false).setSelectedDate(picked);
    }
  }
}