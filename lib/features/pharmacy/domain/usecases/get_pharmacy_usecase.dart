import '../entities/pharmacy_entity.dart';
import '../repository/pharmacy_repo.dart';

class GetPharmacyUseCase {
  final PharmacyRepo repo;

  GetPharmacyUseCase(this.repo);

  List<PharmacyEntity> call() {
    return repo.getPharmacies();
  }
}
