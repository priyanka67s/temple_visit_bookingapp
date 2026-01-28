import 'dart:convert';
import 'dart:io';
import 'package:temple_visit_booking_app/features/bookings/data/models/booking_model.dart';
import 'package:temple_visit_booking_app/features/bookings/data/models/visitor_model.dart';
import 'package:temple_visit_booking_app/features/bookings/domain/entity/booking_entity.dart';

abstract class BookingRepository {
  Future<BookingModel> createBooking(BookingEntity booking);
  Future<List<BookingModel>> getBookings();
  Future<BookingModel> getBookingById(String id);
  Future<bool> cancelBooking(String id);
}

class MockBookingRepository implements BookingRepository {
  final List<BookingModel> _bookings = [];
  
  @override
  Future<BookingModel> createBooking(BookingEntity booking) async {
    // Simulate API call delay
    await Future.delayed(const Duration(seconds: 1));
    
    final bookingModel = BookingModel(
      id: booking.id,
      templeName: booking.templeName,
      visitDate: booking.visitDate,
      timeSlot: booking.timeSlot,
      visitors: booking.visitors
          .map((visitor) => VisitorModel(
                id: visitor.id,
                name: visitor.name,
                age: visitor.age,
                gender: visitor.gender,
                idProofType: visitor.idProofType,
                idNumber: visitor.idNumber,
                mobile: visitor.mobile,
              ))
          .toList(),
      status: booking.status,
      createdAt: booking.createdAt,
    );
    
    _bookings.add(bookingModel);
    return bookingModel;
  }
  
  @override
  Future<List<BookingModel>> getBookings() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return List.from(_bookings);
  }
  
  @override
  Future<BookingModel> getBookingById(String id) async {
    await Future.delayed(const Duration(milliseconds: 500));
    final booking = _bookings.firstWhere(
      (booking) => booking.id == id,
      orElse: () => throw Exception('Booking not found'),
    );
    return booking;
  }
  
  @override
  Future<bool> cancelBooking(String id) async {
    await Future.delayed(const Duration(seconds: 1));
    final index = _bookings.indexWhere((booking) => booking.id == id);
    if (index != -1) {
      _bookings[index] = _bookings[index].copyWith(status: 'cancelled');
      return true;
    }
    return false;
  }
  
  // Mock data for development
  void seedMockData() {
    final now = DateTime.now();
    
    _bookings.addAll([
      BookingModel(
        id: 'BOOK001',
        templeName: 'Sri Venkateswara Temple',
        visitDate: now.add(const Duration(days: 2)),
        timeSlot: 'Morning (6 AM - 12 PM)',
        visitors: [
          VisitorModel(
            id: 'V001',
            name: 'John Doe',
            age: 30,
            gender: 'Male',
            idProofType: 'Aadhar',
            idNumber: 'XXXX-XXXX-1234',
            mobile: '9876543210',
          ),
        ],
        status: 'confirmed',
        createdAt: now.subtract(const Duration(days: 1)),
      ),
      BookingModel(
        id: 'BOOK002',
        templeName: 'Sri Venkateswara Temple',
        visitDate: now.add(const Duration(days: 5)),
        timeSlot: 'Afternoon (12 PM - 4 PM)',
        visitors: [
          VisitorModel(
            id: 'V002',
            name: 'Jane Smith',
            age: 28,
            gender: 'Female',
            idProofType: 'Passport',
            idNumber: 'A12345678',
            mobile: '9876543211',
          ),
          VisitorModel(
            id: 'V003',
            name: 'Robert Smith',
            age: 32,
            gender: 'Male',
            idProofType: 'Aadhar',
            idNumber: 'XXXX-XXXX-5678',
            mobile: '9876543212',
          ),
        ],
        status: 'confirmed',
        createdAt: now.subtract(const Duration(days: 3)),
      ),
    ]);
  }
}