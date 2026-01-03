import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:login_dashboard/src/core/api/api_service.dart';
import 'package:login_dashboard/src/transfers/presentation/bloc/transfer_bloc.dart';
import 'package:login_dashboard/src/transfers/presentation/bloc/transfer_event.dart';
import 'package:login_dashboard/src/transfers/presentation/bloc/transfer_state.dart';

class FundTransferScreen extends StatelessWidget {
  const FundTransferScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Fund Transfer'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            context.pop();
          },
        ),
      ),
      body: BlocProvider(
        create: (context) => TransferBloc(apiService: context.read<ApiService>()),
        child: BlocListener<TransferBloc, TransferState>(
          listener: (context, state) {
            if (state is TransferSuccess) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Transfer successful!'),
                ),
              );
              context.pop();
            } else if (state is TransferFailure) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.error),
                ),
              );
            }
          },
          child: const FundTransferForm(),
        ),
      ),
    );
  }
}

class FundTransferForm extends StatefulWidget {
  const FundTransferForm({super.key});

  @override
  State<FundTransferForm> createState() => _FundTransferFormState();
}

class _FundTransferFormState extends State<FundTransferForm> {
  final _fromAccountIdController = TextEditingController();
  final _toAccountIdController = TextEditingController();
  final _amountController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          TextFormField(
            controller: _fromAccountIdController,
            decoration: const InputDecoration(
              labelText: 'From Account ID',
            ),
          ),
          TextFormField(
            controller: _toAccountIdController,
            decoration: const InputDecoration(
              labelText: 'To Account ID',
            ),
          ),
          TextFormField(
            controller: _amountController,
            decoration: const InputDecoration(
              labelText: 'Amount (MYR)',
            ),
            keyboardType: TextInputType.number,
          ),
          const SizedBox(height: 16),
          BlocBuilder<TransferBloc, TransferState>(
            builder: (context, state) {
              if (state is TransferLoading) {
                return const CircularProgressIndicator();
              }
              return ElevatedButton(
                onPressed: () {
                  context.read<TransferBloc>().add(
                        TransferRequested(
                          fromAccountId: _fromAccountIdController.text,
                          toAccountId: _toAccountIdController.text,
                          amount: double.parse(_amountController.text),
                        ),
                      );
                },
                child: const Text('Transfer'),
              );
            },
          ),
        ],
      ),
    );
  }
}
