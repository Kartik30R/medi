import '../../domain/entities/reminder.dart';

class ReminderModel extends Reminder {
  ReminderModel({
    required super.id,
    required super.title,
    required super.fileUrl,
    required super.isLink,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'fileUrl': fileUrl,
      'isLink': isLink,
    };
  }

  factory ReminderModel.fromMap(Map<String, dynamic> map) {
    return ReminderModel(
      id: map['id'],
      title: map['title'],
      fileUrl: map['fileUrl'],
      isLink: map['isLink'],
    );
  }
}
