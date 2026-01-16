import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../data/data_sources/auth_data_source.dart';
import '../../../data/models/user_model.dart';
import 'package:book_task/core/http/failure.dart';

part 'register_event.dart';
part 'register_state.dart';

class RegisterBloc extends Bloc<RegisterEvent, RegisterState> {
  final AuthDataSource _authDataSource;

  RegisterBloc(this._authDataSource) : super(RegisterInitial()) {
    on<RegisterSubmitted>(_onRegisterSubmitted);
  }

  Future<void> _onRegisterSubmitted(
    RegisterSubmitted event,
    Emitter<RegisterState> emit,
  ) async {
    emit(RegisterLoading());
    final result = await _authDataSource.register(email: event.email, password: event.password, name: event.name, passwordConfirmation: event.passwordConfirmation);
    result.fold(
      (failure) => emit(RegisterFailure(failure)),
      (user) => emit(RegisterSuccess(user)),
    );
  }
}
