import 'package:equatable/equatable.dart';
import 'package:login_dashboard/src/core/models/account.dart';

abstract class AccountState extends Equatable {
  const AccountState();

  @override
  List<Object> get props => [];
}

class AccountInitial extends AccountState {}

class AccountLoading extends AccountState {}

class AccountLoaded extends AccountState {
  final List<Account> accounts;

  const AccountLoaded({required this.accounts});

  @override
  List<Object> get props => [accounts];
}

class AccountError extends AccountState {
  final String error;

  const AccountError({required this.error});

  @override
  List<Object> get props => [error];
}
