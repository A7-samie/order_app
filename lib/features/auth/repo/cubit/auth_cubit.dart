// ignore_for_file: non_constant_identifier_names, avoid_types_as_parameter_names, unused_import

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:orderapp/core/constants/data_saved.dart';
import 'package:orderapp/features/auth/model/user_model.dart';
import 'package:orderapp/features/auth/repo/auth_repo.dart';
import 'package:orderapp/features/auth/repo/cubit/auth_state.dart';

class AuthCubit extends Cubit<AuthState>{
  AuthCubit( this._authRepo) :  super(AuthInitial());
  // ignore: unused_field
  final AuthRepo _authRepo;
  void login({required String email,required String password})async{
    emit(AuthLoding());
    final result= await _authRepo.loginUser(email: email, password: password);
    return result.fold((error){
      emit(AuthError(error));
    }, (UserModel){
      UserData.userModel=UserModel;
emit(Authsuccess("login successfully  $UserModel"));
    });
    

  }

   void register({required String email,required String username,required String password})async{
    emit(AuthLoding());
    final result= await _authRepo.registerUser(email: email, password: password,username: username);
    return result.fold((error){
      emit(AuthError(error));
    }, (UserModel){
emit(Authsuccess("Register successfully  $UserModel"));
    });
    

  }
}