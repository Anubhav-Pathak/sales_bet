part of 'admin_bloc.dart';

abstract class AdminEvent extends Equatable {
  const AdminEvent();

  @override
  List<Object?> get props => [];
}

class SeedDataRequested extends AdminEvent {
  const SeedDataRequested();
}

class CheckDataExistsRequested extends AdminEvent {
  const CheckDataExistsRequested();
}

class ClearAllDataRequested extends AdminEvent {
  const ClearAllDataRequested();
}
