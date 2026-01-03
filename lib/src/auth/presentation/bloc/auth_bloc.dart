import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:login_dashboard/src/auth/presentation/bloc/auth_event.dart';
import 'package:login_dashboard/src/auth/presentation/bloc/auth_state.dart';
import 'package:login_dashboard/src/core/api/api_service.dart';
import 'package:login_dashboard/src/core/models/user.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final ApiService apiService;

  AuthBloc({required this.apiService}) : super(AuthInitial()) {
    on<LoginRequested>((event, emit) async {
      emit(AuthLoading());
      try {
        final User? user = await apiService.login(event.username, event.password);
        if (user != null) {
          emit(AuthSuccess(user: user));
        } else {
          emit(const AuthFailure(error: 'Invalid username or password'));
        }
      } catch (e) {
        emit(AuthFailure(error: e.toString()));
      }
    });
  }
}
