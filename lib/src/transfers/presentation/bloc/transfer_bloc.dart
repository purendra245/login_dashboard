import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:login_dashboard/src/core/api/api_service.dart';
import 'package:login_dashboard/src/transfers/presentation/bloc/transfer_event.dart';
import 'package:login_dashboard/src/transfers/presentation/bloc/transfer_state.dart';

class TransferBloc extends Bloc<TransferEvent, TransferState> {
  final ApiService apiService;

  TransferBloc({required this.apiService}) : super(TransferInitial()) {
    on<TransferRequested>((event, emit) async {
      emit(TransferLoading());
      try {
        final bool success = await apiService.transferFunds(
          event.fromAccountId,
          event.toAccountId,
          event.amount,
        );
        if (success) {
          emit(TransferSuccess());
        } else {
          emit(const TransferFailure(error: 'Transfer failed'));
        }
      } catch (e) {
        emit(TransferFailure(error: e.toString()));
      }
    });
  }
}
