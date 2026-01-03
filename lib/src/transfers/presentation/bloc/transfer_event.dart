import 'package:equatable/equatable.dart';

abstract class TransferEvent extends Equatable {
  const TransferEvent();

  @override
  List<Object> get props => [];
}

class TransferRequested extends TransferEvent {
  final String fromAccountId;
  final String toAccountId;
  final double amount;

  const TransferRequested({
    required this.fromAccountId,
    required this.toAccountId,
    required this.amount,
  });

  @override
  List<Object> get props => [fromAccountId, toAccountId, amount];
}
