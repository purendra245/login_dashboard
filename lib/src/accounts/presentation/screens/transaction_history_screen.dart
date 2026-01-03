import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:login_dashboard/src/accounts/presentation/bloc/transaction_bloc.dart';
import 'package:login_dashboard/src/accounts/presentation/bloc/transaction_event.dart';
import 'package:login_dashboard/src/accounts/presentation/bloc/transaction_state.dart';
import 'package:login_dashboard/src/core/api/api_service.dart';
import 'package:login_dashboard/src/core/models/account.dart';

class TransactionHistoryScreen extends StatelessWidget {
  const TransactionHistoryScreen({super.key, this.account});
  final Account? account;

  @override
  Widget build(BuildContext context) {
    if (account == null) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Error'),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () {
              context.pop();
            },
          ),
        ),
        body: const Center(
          child: Text('Account not found.'),
        ),
      );
    }
    return Scaffold(
      appBar: AppBar(
        title: const Text('Transaction History'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            context.pop();
          },
        ),
      ),
      body: BlocProvider(
        create: (context) =>
            TransactionBloc(apiService: context.read<ApiService>())
              ..add(FetchTransactions(accountId: account!.id)),
        child: BlocBuilder<TransactionBloc, TransactionState>(
          builder: (context, state) {
            if (state is TransactionLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is TransactionLoaded) {
              return ListView.builder(
                itemCount: state.transactions.length,
                itemBuilder: (context, index) {
                  final transaction = state.transactions[index];
                  return ListTile(
                    title: Text(transaction.description),
                    subtitle: Text(
                      'MYR ${transaction.amount.toStringAsFixed(2)}',
                      style: const TextStyle(
                        color: Colors.black, // Dark grey for transaction amount
                      ),
                    ),
                  );
                },
              );
            } else if (state is TransactionError) {
              return Center(child: Text(state.error));
            }
            return const Center(child: Text('No transactions found.'));
          },
        ),
      ),
    );
  }
}
