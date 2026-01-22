import '../repository/reminder_repository.dart';

class AddReminderUseCase {
  final ReminderRepository repo;

  AddReminderUseCase(this.repo);

  Future<void> call({
    required String title,
    required String source,
    required bool isLink,
  }) {
    return repo.addReminder(
      title: title,
      source: source,
      isLink: isLink,
    );
  }
}
