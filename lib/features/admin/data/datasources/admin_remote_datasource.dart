import '../../../../core/services/firestore_data_seeder.dart';

abstract class AdminRemoteDataSource {
  Future<void> seedData();
  Future<bool> checkDataExists();
  Future<void> clearAllData();
}

class AdminRemoteDataSourceImpl implements AdminRemoteDataSource {
  @override
  Future<void> seedData() async {
    await FirestoreDataSeeder.seedInitialData();
  }

  @override
  Future<bool> checkDataExists() async {
    return await FirestoreDataSeeder.hasData();
  }

  @override
  Future<void> clearAllData() async {
    await FirestoreDataSeeder.clearAllData();
  }
}
