import 'package:flutter/material.dart';
import '../../domain/entities/pharmacy_entity.dart';
import '../../domain/usecases/get_pharmacy_usecase.dart';

class PharmacyProvider extends ChangeNotifier {
  final GetPharmacyUseCase getPharmacyUseCase;

  PharmacyProvider(this.getPharmacyUseCase);

  List<PharmacyEntity> pharmacies = [];

  void loadPharmacies() {
    pharmacies = getPharmacyUseCase();
    notifyListeners();
  }
}
