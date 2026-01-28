class VisitorEntity {
  final String id;
  final String name;
  final int age;
  final String gender;
  final String idProofType;
  final String idNumber;
  final String mobile;

  VisitorEntity({
    required this.id,
    required this.name,
    required this.age,
    required this.gender,
    required this.idProofType,
    required this.idNumber,
    required this.mobile,
  });

  VisitorEntity copyWith({
    String? id,
    String? name,
    int? age,
    String? gender,
    String? idProofType,
    String? idNumber,
    String? mobile,
  }) {
    return VisitorEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      age: age ?? this.age,
      gender: gender ?? this.gender,
      idProofType: idProofType ?? this.idProofType,
      idNumber: idNumber ?? this.idNumber,
      mobile: mobile ?? this.mobile,
    );
  }
}