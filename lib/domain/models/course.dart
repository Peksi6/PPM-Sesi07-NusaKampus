class Course {
  final String id;
  final String name;
  final String day;
  final String time;
  final String room;

  const Course({
    required this.id,
    required this.name,
    required this.day,
    required this.time,
    required this.room,
  });

  factory Course.fromJson(Map<String, dynamic> json) {
    return Course(
      id: json['id'] as String,
      name: json['name'] as String,
      day: json['day'] as String,
      time: json['time'] as String,
      room: json['room'] as String,
    );
  }
}
