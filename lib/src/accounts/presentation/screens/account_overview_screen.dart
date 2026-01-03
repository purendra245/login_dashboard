import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:login_dashboard/src/accounts/presentation/bloc/account_bloc.dart';
import 'package:login_dashboard/src/accounts/presentation/bloc/account_event.dart';
import 'package:login_dashboard/src/accounts/presentation/bloc/account_state.dart';
import 'package:login_dashboard/src/app/auth_provider.dart';
import 'package:login_dashboard/src/core/api/api_service.dart';

class AccountOverviewScreen extends StatelessWidget {
  const AccountOverviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.red[50], // Slightly darker background
      appBar: AppBar(
        title: const Text('Account Overview'),
        backgroundColor: const Color(0xFFE53935), // Hong Leong Bank's red
        foregroundColor: Colors.white, // White icons and text on app bar
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              context.read<AuthProvider>().logout();
            },
          ),
        ],
      ),
      body: BlocProvider(
        create: (context) => AccountBloc(apiService: context.read<ApiService>())
          ..add(const FetchAccounts(userId: '1')),
        child: BlocBuilder<AccountBloc, AccountState>(
          builder: (context, state) {
            if (state is AccountLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is AccountLoaded) {
              final totalBalance = state.accounts.fold(0.0, (sum, account) => sum + account.balance);
              return Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Center(
                      child: Column(
                        children: [
                          const Text(
                            'Total Balance',
                            style: TextStyle(
                              fontSize: 18,
                              color: Colors.black54,
                            ),
                          ),
                          Text(
                            'MYR ${totalBalance.toStringAsFixed(2)}',
                            style: const TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87, // Dark grey for total balance
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    child: ListView.builder(
                      padding: const EdgeInsets.all(8.0),
                      itemCount: state.accounts.length,
                      itemBuilder: (context, index) {
                        final account = state.accounts[index];
                        return Card(
                          margin: const EdgeInsets.symmetric(vertical: 8.0),
                          elevation: 8.0, // Increased elevation for a more prominent shadow
                          shadowColor: Colors.deepPurpleAccent.withOpacity(0.4), // Custom shadow color
                          color: Colors.white, // Explicitly set card background color
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15.0), // Slightly more rounded corners
                          ),
                          child: ListTile(
                            contentPadding: const EdgeInsets.all(16.0),
                            title: Text(
                              account.name,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            subtitle: Padding(
                              padding: const EdgeInsets.only(top: 8.0),
                              child: Text(
                                'Balance: MYR ${account.balance.toStringAsFixed(2)}',
                                style: const TextStyle(
                                  fontSize: 16,
                                  color: Colors.black, // Dark grey for individual account balance
                                ),
                              ),
                            ),
                            trailing: const Icon(Icons.arrow_forward_ios),
                            onTap: () {
                              context.push('/transactions', extra: account);
                            },
                          ),
                        );
                      },
                    ),
                  ),
                ],
              );
            } else if (state is AccountError) {
              return Center(child: Text(state.error));
            }
            return const Center(child: Text('No accounts found.'));
          },
        ),
      ),
    );
  }
}
