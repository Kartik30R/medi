import 'package:flutter/material.dart';
import '../../domain/entities/reminder.dart';
import '../../domain/usecases/add_reminder_usecase.dart';
import '../../domain/usecases/get_reminder_usecase.dart';

class ReminderProvider extends ChangeNotifier {
  final AddReminderUseCase addUseCase;
  final GetReminderUseCase getUseCase;

  ReminderProvider(this.addUseCase, this.getUseCase);

  List<Reminder> reminders = [];

  Future<void> loadReminders() async {
    reminders = await getUseCase();
    notifyListeners();
  }

  Future<void> addReminder({
    required String title,
    required String source,
    required bool isLink,
  }) async {
    await addUseCase(
      title: title,
      source: source,
      isLink: isLink,
    );
    await loadReminders();
  }
}
