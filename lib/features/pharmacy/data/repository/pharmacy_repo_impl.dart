import '../../domain/entities/pharmacy_entity.dart';
import '../../domain/repository/pharmacy_repo.dart';
import '../datasource/pharmacy_local_ds.dart';

class PharmacyRepoImpl implements PharmacyRepo {
  final PharmacyLocalDataSource localDataSource;

  PharmacyRepoImpl(this.localDataSource);

  @override
  List<PharmacyEntity> getPharmacies() {
    return localDataSource.getPharmacies();
  }
}
