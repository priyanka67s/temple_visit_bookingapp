import 'package:flutter/material.dart';

import 'package:temple_visit_booking_app/features/bookings/data/models/booking_model.dart';
import 'package:temple_visit_booking_app/features/bookings/data/models/visitor_model.dart';
import 'package:temple_visit_booking_app/features/bookings/data/repository/booking_repository.dart';
import 'package:uuid/uuid.dart';

class BookingProvider extends ChangeNotifier {
  final Uuid _uuid = const Uuid();
  final BookingRepository _repository = MockBookingRepository();
  
  String _templeName = 'Sri Venkateswara Temple';
  DateTime? _selectedDate;
  String? _selectedTimeSlot;
  int _visitorCount = 1;
  List<VisitorModel> _visitors = [];
  BookingModel? _currentBooking;
  List<BookingModel> _allBookings = [];
  bool _isLoading = false;
  String? _error;
  
  // Getters
  String get templeName => _templeName;
  DateTime? get selectedDate => _selectedDate;
  String? get selectedTimeSlot => _selectedTimeSlot;
  int get visitorCount => _visitorCount;
  List<VisitorModel> get visitors => _visitors;
  BookingModel? get currentBooking => _currentBooking;
  List<BookingModel> get allBookings => _allBookings;
  bool get isLoading => _isLoading;
  String? get error => _error;
  
  BookingProvider() {
    // Seed mock data on initialization
    (_repository as MockBookingRepository).seedMockData();
    _loadBookings();
  }
  
  // Setters
  void setTempleName(String name) {
    _templeName = name;
    notifyListeners();
  }
  
  void setSelectedDate(DateTime date) {
    _selectedDate = date;
    notifyListeners();
  }
  
  void setSelectedTimeSlot(String slot) {
    _selectedTimeSlot = slot;
    notifyListeners();
  }
  
  void setVisitorCount(int count) {
    _visitorCount = count;
    // Initialize visitors list
    _visitors = List.generate(count, (index) => VisitorModel(
      id: _uuid.v4(),
      name: '',
      age: 0,
      gender: 'Male',
      idProofType: 'Aadhar',
      idNumber: '',
      mobile: '',
    ));
    notifyListeners();
  }
  
  void updateVisitor(int index, VisitorModel visitor) {
    if (index < _visitors.length) {
      _visitors[index] = visitor;
      notifyListeners();
    }
  }
  
  Future<void> createBooking() async {
    if (_selectedDate == null || _selectedTimeSlot == null) {
      throw Exception('Date and time slot must be selected');
    }
    
    _isLoading = true;
    _error = null;
    notifyListeners();
    
    try {
      final booking = BookingModel(
        id: _uuid.v4().substring(0, 8).toUpperCase(),
        templeName: _templeName,
        visitDate: _selectedDate!,
        timeSlot: _selectedTimeSlot!,
        visitors: List.from(_visitors),
        createdAt: DateTime.now(),
      );
      
      _currentBooking = await _repository.createBooking(booking);
      
      // Add to all bookings list
      _allBookings.add(_currentBooking!);
      
      // Reset form data after booking
      resetBookingForm();
      
      _error = null;
    } catch (e) {
      _error = e.toString();
      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
  
  Future<void> _loadBookings() async {
    _isLoading = true;
    notifyListeners();
    
    try {
      _allBookings = await _repository.getBookings();
      _error = null;
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
  
  Future<void> cancelBooking(String bookingId) async {
    _isLoading = true;
    notifyListeners();
    
    try {
      final success = await _repository.cancelBooking(bookingId);
      if (success) {
        // Update local state
        final index = _allBookings.indexWhere((b) => b.id == bookingId);
        if (index != -1) {
          _allBookings[index] = _allBookings[index].copyWith(status: 'cancelled');
        }
      }
      _error = null;
    } catch (e) {
      _error = e.toString();
      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
  
  void resetBookingForm() {
    _selectedDate = null;
    _selectedTimeSlot = null;
    _visitorCount = 1;
    _visitors = [VisitorModel(
      id: _uuid.v4(),
      name: '',
      age: 0,
      gender: 'Male',
      idProofType: 'Aadhar',
      idNumber: '',
      mobile: '',
    )];
    notifyListeners();
  }
  
  bool validateBookingDetails() {
    return _selectedDate != null &&
           _selectedTimeSlot != null &&
           _visitorCount > 0;
  }
  
 bool validateVisitorDetails() {
  for (var visitor in _visitors) {
    if (visitor.name.isEmpty ||
        visitor.age <= 0 ||
        // visitor.gender.isEmpty ||        // Add this line
        // visitor.idProofType.isEmpty ||   // Add this line
        visitor.idNumber.isEmpty ||
        visitor.mobile.isEmpty) {
      return false;
    }
  }
  return true;
}
  
  List<BookingModel> get upcomingBookings {
    return _allBookings.where((booking) => booking.isUpcoming).toList();
  }
  
  List<BookingModel> get pastBookings {
    return _allBookings.where((booking) => !booking.isUpcoming).toList();
  }
}