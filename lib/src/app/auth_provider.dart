import 'package:flutter/foundation.dart';

class AuthProvider extends ValueNotifier<bool> {
  AuthProvider() : super(false);

  void login() {
    value = true;
  }

  void logout() {
    value = false;
  }
}
