import 'package:cloud_firestore/cloud_firestore.dart';
import '../model/reminder_model.dart';

class ReminderRemoteDataSource {
  final _firestore = FirebaseFirestore.instance;
  final _collection = 'reminders';

  Future<void> addReminder(ReminderModel model) async {
    await _firestore
        .collection(_collection)
        .doc(model.id)
        .set(model.toMap());
  }

  Future<List<ReminderModel>> getReminders() async {
    final snapshot = await _firestore.collection(_collection).get();

    return snapshot.docs
        .map((e) => ReminderModel.fromMap(e.data()))
        .toList();
  }
}
