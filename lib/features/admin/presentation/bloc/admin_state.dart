part of 'admin_bloc.dart';

abstract class AdminState extends Equatable {
  const AdminState();

  @override
  List<Object?> get props => [];
}

class AdminInitial extends AdminState {
  const AdminInitial();
}

class AdminLoading extends AdminState {
  const AdminLoading();
}

class AdminSuccess extends AdminState {
  final String message;
  final bool dataExists;

  const AdminSuccess({
    required this.message,
    required this.dataExists,
  });

  @override
  List<Object?> get props => [message, dataExists];
}

class AdminError extends AdminState {
  final String message;

  const AdminError({required this.message});

  @override
  List<Object?> get props => [message];
}
