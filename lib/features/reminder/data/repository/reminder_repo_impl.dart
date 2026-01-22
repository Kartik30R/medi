import 'dart:io';
import 'package:medi/core/network/cloudnary_service.dart';

import '../../domain/entities/reminder.dart';
import '../../domain/repository/reminder_repository.dart';
import '../datasource/reminder_remote_ds.dart';
import '../model/reminder_model.dart';
 
class ReminderRepoImpl implements ReminderRepository {
  final ReminderRemoteDataSource remoteDS;
  final CloudinaryService cloudinary;

  ReminderRepoImpl(this.remoteDS, this.cloudinary);

  @override
  Future<void> addReminder({
    required String title,
    required String source,
    required bool isLink,
  }) async {
    final fileUrl = isLink
        ? await cloudinary.uploadFromLink(source)
        : await cloudinary.uploadFile(File(source));

    final model = ReminderModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
      fileUrl: fileUrl,
      isLink: isLink,
    );

    await remoteDS.addReminder(model);
  }

  @override
  Future<List<Reminder>> getReminders() async {
    return await remoteDS.getReminders();
  }
}
