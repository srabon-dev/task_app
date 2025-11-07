part of 'login_cubit.dart';

sealed class LoginState extends Equatable {
  const LoginState();
}

class LoginInitial extends LoginState {
  @override
  List<Object> get props => [];
}

class LoginLoading extends LoginState {
  @override
  List<Object> get props => [];
}

class LoginCompleted extends LoginState {
  final LoginEntities entities;
  const LoginCompleted(this.entities);

  @override
  List<Object> get props => [entities];
}

class LoginError extends LoginState {
  final String message;

  const LoginError(this.message);

  @override
  List<Object> get props => [message];
}
