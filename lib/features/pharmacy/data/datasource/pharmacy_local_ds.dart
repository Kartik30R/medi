 import 'package:medi/core/utils/app_constants.dart';

import '../model/pharmacy_model.dart';

class PharmacyLocalDataSource {
  List<PharmacyModel> getPharmacies() {
    return AppConstants.pharmacyList
        .map((e) => PharmacyModel.fromMap(e))
        .toList();
  }
}

