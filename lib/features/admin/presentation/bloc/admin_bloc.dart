import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/usecases/usecase.dart';
import '../../domain/usecases/seed_data_usecase.dart';

part 'admin_event.dart';
part 'admin_state.dart';

class AdminBloc extends Bloc<AdminEvent, AdminState> {
  final SeedDataUseCase seedDataUseCase;
  final CheckDataExistsUseCase checkDataExistsUseCase;
  final ClearAllDataUseCase clearAllDataUseCase;

  AdminBloc({
    required this.seedDataUseCase,
    required this.checkDataExistsUseCase,
    required this.clearAllDataUseCase,
  }) : super(const AdminInitial()) {
    on<SeedDataRequested>(_onSeedDataRequested);
    on<CheckDataExistsRequested>(_onCheckDataExistsRequested);
    on<ClearAllDataRequested>(_onClearAllDataRequested);
  }

  void _onSeedDataRequested(
    SeedDataRequested event,
    Emitter<AdminState> emit,
  ) async {
    emit(const AdminLoading());
    
    final result = await seedDataUseCase(NoParams());
    
    result.fold(
      (failure) => emit(AdminError(message: 'Failed to seed data: ${failure.toString()}')),
      (_) => emit(const AdminSuccess(
        message: 'Data seeded successfully!',
        dataExists: true,
      )),
    );
  }

  void _onCheckDataExistsRequested(
    CheckDataExistsRequested event,
    Emitter<AdminState> emit,
  ) async {
    emit(const AdminLoading());
    
    final result = await checkDataExistsUseCase(NoParams());
    
    result.fold(
      (failure) => emit(AdminError(message: 'Failed to check data: ${failure.toString()}')),
      (dataExists) => emit(AdminSuccess(
        message: dataExists 
            ? 'Data already exists in Firestore' 
            : 'No data found in Firestore',
        dataExists: dataExists,
      )),
    );
  }

  void _onClearAllDataRequested(
    ClearAllDataRequested event,
    Emitter<AdminState> emit,
  ) async {
    emit(const AdminLoading());
    
    final result = await clearAllDataUseCase(NoParams());
    
    result.fold(
      (failure) => emit(AdminError(message: 'Failed to clear data: ${failure.toString()}')),
      (_) => emit(const AdminSuccess(
        message: 'All data cleared successfully!',
        dataExists: false,
      )),
    );
  }
}
