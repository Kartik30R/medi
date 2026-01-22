import '../entities/reminder.dart';

abstract class ReminderRepository {
  Future<void> addReminder({
    required String title,
    required String source,
    required bool isLink,
  });

  Future<List<Reminder>> getReminders();
}
