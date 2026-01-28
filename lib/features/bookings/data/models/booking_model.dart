import 'package:temple_visit_booking_app/features/bookings/domain/entity/booking_entity.dart';
import 'visitor_model.dart';

class BookingModel extends BookingEntity {
  BookingModel({
    required super.id,
    required super.templeName,
    required super.visitDate,
    required super.timeSlot,
    required super.visitors,
    super.status = 'confirmed',
    required super.createdAt,
  });

  factory BookingModel.fromJson(Map<String, dynamic> json) {
    return BookingModel(
      id: json['id'],
      templeName: json['templeName'],
      visitDate: DateTime.parse(json['visitDate']),
      timeSlot: json['timeSlot'],
      visitors: (json['visitors'] as List)
          .map((visitor) => VisitorModel.fromJson(visitor))
          .toList(),
      status: json['status'] ?? 'confirmed',
      createdAt: DateTime.parse(json['createdAt']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'templeName': templeName,
      'visitDate': visitDate.toIso8601String(),
      'timeSlot': timeSlot,
      'visitors': visitors.map((visitor) => (visitor as VisitorModel).toJson()).toList(),
      'status': status,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  String get formattedDate {
    final day = visitDate.day.toString().padLeft(2, '0');
    final month = visitDate.month.toString().padLeft(2, '0');
    final year = visitDate.year;
    return '$day/$month/$year';
  }

  String get formattedTime {
    switch (timeSlot) {
      case 'Morning (6 AM - 12 PM)':
        return '6:00 AM - 12:00 PM';
      case 'Afternoon (12 PM - 4 PM)':
        return '12:00 PM - 4:00 PM';
      case 'Evening (4 PM - 8 PM)':
        return '4:00 PM - 8:00 PM';
      default:
        return timeSlot;
    }
  }

  double get totalDonation {
    // Mock calculation - can be extended based on business logic
    const double perPersonDonation = 100.0;
    return visitorCount * perPersonDonation;
  }

  bool get isUpcoming {
    return visitDate.isAfter(DateTime.now());
  }

  bool get isToday {
    final now = DateTime.now();
    return visitDate.year == now.year &&
        visitDate.month == now.month &&
        visitDate.day == now.day;
  }

  BookingModel copyWith({
    String? id,
    String? templeName,
    DateTime? visitDate,
    String? timeSlot,
    List<VisitorModel>? visitors,
    String? status,
    DateTime? createdAt,
  }) {
    return BookingModel(
      id: id ?? this.id,
      templeName: templeName ?? this.templeName,
      visitDate: visitDate ?? this.visitDate,
      timeSlot: timeSlot ?? this.timeSlot,
      visitors: visitors ?? this.visitors,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}