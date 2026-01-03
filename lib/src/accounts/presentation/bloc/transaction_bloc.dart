import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:login_dashboard/src/accounts/presentation/bloc/transaction_event.dart';
import 'package:login_dashboard/src/accounts/presentation/bloc/transaction_state.dart';
import 'package:login_dashboard/src/core/api/api_service.dart';
import 'package:login_dashboard/src/core/models/transaction.dart';

class TransactionBloc extends Bloc<TransactionEvent, TransactionState> {
  final ApiService apiService;

  TransactionBloc({required this.apiService}) : super(TransactionInitial()) {
    on<FetchTransactions>((event, emit) async {
      emit(TransactionLoading());
      try {
        final List<Transaction> transactions = await apiService.getTransactions(event.accountId);
        emit(TransactionLoaded(transactions: transactions));
      } catch (e) {
        emit(TransactionError(error: e.toString()));
      }
    });
  }
}
