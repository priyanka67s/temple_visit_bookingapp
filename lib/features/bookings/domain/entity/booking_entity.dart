import 'package:temple_visit_booking_app/features/bookings/domain/entity/visitor_entity.dart';

class BookingEntity {
  final String id;
  final String templeName;
  final DateTime visitDate;
  final String timeSlot;
  final List<VisitorEntity> visitors;
  final String status;
  final DateTime createdAt;

  BookingEntity({
    required this.id,
    required this.templeName,
    required this.visitDate,
    required this.timeSlot,
    required this.visitors,
    this.status = 'confirmed',
    required this.createdAt,
  });

  int get visitorCount => visitors.length;
}