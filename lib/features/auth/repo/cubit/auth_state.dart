
abstract class AuthState {}
  class AuthInitial extends AuthState{}
class AuthLoding extends AuthState{

}

class Authsuccess extends AuthState{
 final String message;
  Authsuccess( this.message);

}
class AuthError extends AuthState{
  final String message;
  AuthError(this.message);
}
