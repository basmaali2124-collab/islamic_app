class ReminderModel {
  final int id;
  final String title;
  final int hour;
  final int minute;
  final bool isDaily;
  final bool isActive;

  ReminderModel({
    required this.id,
    required this.title,
    required this.hour,
    required this.minute,
    required this.isDaily,
    required this.isActive,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'title': title,
        'hour': hour,
        'minute': minute,
        'isDaily': isDaily,
        'isActive': isActive,
      };

  factory ReminderModel.fromMap(Map<String, dynamic> map) => ReminderModel(
        id: map['id'],
        title: map['title'],
        hour: map['hour'],
        minute: map['minute'],
        isDaily: map['isDaily'],
        isActive: map['isActive'],
      );

  String get timeString {
    final h = hour % 12 == 0 ? 12 : hour % 12;
    final m = minute.toString().padLeft(2, '0');
    final period = hour < 12 ? 'AM' : 'PM';
    return '$h:$m $period';
  }
}