import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:login_dashboard/src/accounts/presentation/bloc/account_event.dart';
import 'package:login_dashboard/src/accounts/presentation/bloc/account_state.dart';
import 'package:login_dashboard/src/core/api/api_service.dart';
import 'package:login_dashboard/src/core/models/account.dart';

class AccountBloc extends Bloc<AccountEvent, AccountState> {
  final ApiService apiService;

  AccountBloc({required this.apiService}) : super(AccountInitial()) {
    on<FetchAccounts>((event, emit) async {
      emit(AccountLoading());
      try {
        final List<Account> accounts = await apiService.getAccounts(event.userId);
        emit(AccountLoaded(accounts: accounts));
      } catch (e) {
        emit(AccountError(error: e.toString()));
      }
    });
  }
}
