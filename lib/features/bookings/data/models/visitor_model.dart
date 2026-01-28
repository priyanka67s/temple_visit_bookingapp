
import 'package:temple_visit_booking_app/features/bookings/domain/entity/visitor_entity.dart';

class VisitorModel extends VisitorEntity {
  VisitorModel({
    required super.id,
    required super.name,
    required super.age,
    required super.gender,
    required super.idProofType,
    required super.idNumber,
    required super.mobile,
  });

  factory VisitorModel.fromJson(Map<String, dynamic> json) {
    return VisitorModel(
      id: json['id'],
      name: json['name'],
      age: json['age'],
      gender: json['gender'],
      idProofType: json['idProofType'],
      idNumber: json['idNumber'],
      mobile: json['mobile'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'age': age,
      'gender': gender,
      'idProofType': idProofType,
      'idNumber': idNumber,
      'mobile': mobile,
    };
  }
}