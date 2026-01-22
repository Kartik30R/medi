import '../entities/reminder.dart';
import '../repository/reminder_repository.dart';

class GetReminderUseCase {
  final ReminderRepository repo;

  GetReminderUseCase(this.repo);

  Future<List<Reminder>> call() {
    return repo.getReminders();
  }
}
