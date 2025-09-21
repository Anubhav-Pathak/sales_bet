import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:dartz/dartz.dart';

import '../../../../core/usecases/usecase.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/utils/utils.dart';
import '../../domain/entities/user.dart';
import '../../domain/usecases/sign_in.dart';
import '../../domain/usecases/sign_up.dart';
import '../../domain/usecases/sign_out.dart';
import '../../domain/usecases/get_current_user.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final LoginUserUseCase loginUserUseCase;
  final RegisterUserUseCase registerUserUseCase;
  final LogoutUserUseCase logoutUserUseCase;
  final GetCurrentUserUseCase getCurrentUserUseCase;

  AuthBloc({
    required this.loginUserUseCase,
    required this.registerUserUseCase,
    required this.logoutUserUseCase,
    required this.getCurrentUserUseCase,
  }) : super(AuthInitial()) {
    on<LoginRequested>(_onLoginRequested);
    on<RegisterRequested>(_onRegisterRequested);
    on<LogoutRequested>(_onLogoutRequested);
    on<GetCurrentUserRequested>(_onGetCurrentUserRequested);
  }

  void _onLoginRequested(
    LoginRequested event,
    Emitter<AuthState> emit,
  ) async {
    try {
      ModuleLogger.blocEventReceived('AuthBloc', 'LoginRequested');
      ModuleLogger.authLoginAttempt(event.email);
      emit(AuthLoading());
      
      // Add timeout to prevent hanging
      final result = await loginUserUseCase(LoginUserParams(
        email: event.email,
        password: event.password,
      )).timeout(
        const Duration(seconds: 20),
        onTimeout: () {
          ModuleLogger.authLoginTimeout();
          return Left(ServerFailure());
        },
      );

      result.fold(
        (failure) {
          ModuleLogger.authLoginFailure(failure.toString());
          ModuleLogger.blocStateEmitted('AuthBloc', 'AuthFailure');
          emit(AuthFailure(failure.toString()));
        },
        (user) {
          ModuleLogger.authLoginSuccess(user.uid);
          ModuleLogger.blocStateEmitted('AuthBloc', 'AuthSuccess');
          emit(AuthSuccess(user));
        },
      );
    } catch (e) {
      ModuleLogger.blocError('AuthBloc', 'Unexpected error during login: $e');
      emit(AuthFailure('An unexpected error occurred: ${e.toString()}'));
    }
  }

  void _onRegisterRequested(
    RegisterRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    
    final result = await registerUserUseCase(RegisterUserParams(
      email: event.email,
      password: event.password,
      displayName: event.displayName,
    ));

    result.fold(
      (failure) => emit(AuthFailure(failure.toString())),
      (user) => emit(AuthSuccess(user)),
    );
  }

  void _onLogoutRequested(
    LogoutRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    
    final result = await logoutUserUseCase(NoParams());

    result.fold(
      (failure) => emit(AuthFailure(failure.toString())),
      (_) => emit(AuthInitial()),
    );
  }

  void _onGetCurrentUserRequested(
    GetCurrentUserRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    
    final result = await getCurrentUserUseCase(NoParams());

    result.fold(
      (failure) => emit(AuthFailure(failure.toString())),
      (user) => user != null ? emit(AuthSuccess(user)) : emit(AuthInitial()),
    );
  }
}
