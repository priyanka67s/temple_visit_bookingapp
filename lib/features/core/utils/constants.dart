class AppConstants {
  // App Info
  static const String appName = 'Temple Visit Booking';
  static const String appVersion = '1.0.0';
  
  // Default Temple Info
  static const String defaultTempleName = 'Sri Venkateswara Temple';
  static const String defaultTempleLocation = 'Tirupati, Andhra Pradesh';
  static const String defaultTempleDescription = 'Experience divine serenity and architectural marvel';
  
  // Time Slots
  static const List<String> timeSlots = [
    'Morning (6 AM - 12 PM)',
    'Afternoon (12 PM - 4 PM)',
    'Evening (4 PM - 8 PM)',
  ];
  
  // ID Proof Types
  static const List<String> idProofTypes = [
    'Aadhar',
    'Passport',
    'Driving License',
    'Voter ID',
    'PAN Card',
  ];
  
  // Gender Options
  static const List<String> genderOptions = [
    'Male',
    'Female',
    'Other',
  ];
  
  // Booking Settings
  static const int maxVisitorsPerBooking = 10;
  static const int minVisitorsPerBooking = 1;
  static const int bookingAdvanceDays = 90;
  static const int bookingCancellationHours = 24;
  
  // Mock Data
  static const List<Map<String, dynamic>> mockTemples = [
    {
      'id': 'TEMP001',
      'name': 'Sri Venkateswara Temple',
      'location': 'Tirupati, Andhra Pradesh',
      'description': 'One of the most famous temples in India',
      'image': 'assets/temple_1.jpg',
    },
    {
      'id': 'TEMP002',
      'name': 'Meenakshi Temple',
      'location': 'Madurai, Tamil Nadu',
      'description': 'Ancient temple dedicated to Goddess Meenakshi',
      'image': 'assets/temple_2.jpg',
    },
    {
      'id': 'TEMP003',
      'name': 'Golden Temple',
      'location': 'Amritsar, Punjab',
      'description': 'Spiritual and cultural center of Sikhism',
      'image': 'assets/temple_3.jpg',
    },
  ];
  
  // API Endpoints (for future integration)
  static const String baseUrl = 'https://api.templebooking.com/v1';
  static const String createBookingEndpoint = '$baseUrl/bookings';
  static const String getBookingsEndpoint = '$baseUrl/bookings';
  static const String getTemplesEndpoint = '$baseUrl/temples';
  
  // Local Storage Keys
  static const String authTokenKey = 'auth_token';
  static const String userDataKey = 'user_data';
  static const String bookingsKey = 'bookings_data';
  
  // Date Formats
  static const String dateFormatDisplay = 'dd MMM yyyy';
  static const String dateFormatAPI = 'yyyy-MM-dd';
  static const String timeFormatDisplay = 'hh:mm a';
  static const String dateTimeFormatDisplay = 'dd MMM yyyy, hh:mm a';
}