class StudentInfoModel {
  final String studentName;
  final String id;
  final int age;
  final String address;
  final String whatsapp;
  final String level;
  final String gender;
  final bool done;
  final double DegreeOfConservation;
  final double TajweedDegree;

  StudentInfoModel(
      {required this.studentName,
      required this.age,
      required this.id,
      required this.address,
      required this.whatsapp,
      required this.level,
      required this.gender,
      required this.done,
      required this.DegreeOfConservation,
      required this.TajweedDegree});


  factory StudentInfoModel.fromJson(Map<String, dynamic> json) {
    return StudentInfoModel(
      studentName: json["studentName"],
      age:json["age"],
      address: json["address"],
      id: json["id"],
      whatsapp: json["whatsapp"],
      level: json["level"],
      gender: json["gender"],
      done: json["done"],
      DegreeOfConservation: json["DegreeOfConservation"],
      TajweedDegree: json["TajweedDegree"],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "studentName": studentName,
      "age": age,
      "id": id,
      "address": address,
      "whatsapp": whatsapp,
      "level": level,
      "gender": gender,
      "done": done,
      "DegreeOfConservation": DegreeOfConservation,
      "TajweedDegree": TajweedDegree,
    };
  }
}
