import 'package:equatable/equatable.dart';

abstract class AccountEvent extends Equatable {
  const AccountEvent();

  @override
  List<Object> get props => [];
}

class FetchAccounts extends AccountEvent {
  final String userId;

  const FetchAccounts({required this.userId});

  @override
  List<Object> get props => [userId];
}
