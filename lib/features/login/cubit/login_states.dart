abstract class LoginStates {}

class InitialState extends LoginStates {}
class LoginLoadingState extends LoginStates {}
class LoginSuccessState extends LoginStates {}
class ErrorLoginState extends LoginStates {
  final String message;
  ErrorLoginState({required this.message});
}
