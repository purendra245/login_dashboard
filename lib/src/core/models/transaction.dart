import 'package:equatable/equatable.dart';

class Transaction extends Equatable {
  final String id;
  final String description;
  final double amount;

  const Transaction({required this.id, required this.description, required this.amount});

  @override
  List<Object> get props => [id, description, amount];
}
