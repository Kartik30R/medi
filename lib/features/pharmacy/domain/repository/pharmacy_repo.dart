import '../entities/pharmacy_entity.dart';

abstract class PharmacyRepo {
  List<PharmacyEntity> getPharmacies();
}
