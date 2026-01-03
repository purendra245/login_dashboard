import 'package:login_dashboard/src/core/models/account.dart';
import 'package:login_dashboard/src/core/models/transaction.dart';
import 'package:login_dashboard/src/core/models/user.dart';

class ApiService {
  Future<User?> login(String username, String password) async {
    if (username == 'test' && password == 'test') {
      return const User(id: '1', name: 'Test User', username: 'test');
    }
    return null;
  }

  Future<List<Account>> getAccounts(String userId) async {
    return [
      const Account(id: '1', name: 'Saving Account', balance: 1000.0),
      const Account(id: '2', name: 'Current Account', balance: 2000.0),
      const Account(id: '3', name: 'Credit Card', balance: 300.0),
    ];
  }

  Future<List<Transaction>> getTransactions(String accountId) async {
    return [
      const Transaction(id: '1', description: 'Groceries', amount: -50.0),
      const Transaction(id: '2', description: 'Salary', amount: 2000.0),
      const Transaction(id: '3', description: 'Gas', amount: -30.0),
    ];
  }

  Future<bool> transferFunds(String fromAccountId, String toAccountId, double amount) async {
    return true;
  }
}
