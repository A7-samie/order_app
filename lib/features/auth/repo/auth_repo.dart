// ignore: unused_import
import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:orderapp/features/auth/model/user_model.dart';

class AuthRepo {
  FirebaseAuth firebaseAuth = FirebaseAuth.instance;
  FirebaseFirestore firestore=FirebaseFirestore.instance;

Future<Either<String,String>>registerUser({required String username, required String email,required String password,})async{
 try{
 // ignore: unused_local_variable
 UserCredential user =  await firebaseAuth.createUserWithEmailAndPassword(email: email, password: password);
await firestore.collection("users").doc(user.user!.uid).set({
"username":username,
"email" :email,
"uid" : user.user!.uid
});
log("Account Created successfuly");
return right("Account Created successfuly");

 }catch(e){
  // ignore: prefer_interpolation_to_compose_strings
  log(  "Error when Creating acount" +e.toString());
  // ignore: prefer_interpolation_to_compose_strings
  return Left(  "Error when Creating acount" +e.toString());
 }

}
Future<Either<String,UserModel>> loginUser({required String email,required String password})async{
  try{
   UserCredential user = await firebaseAuth.signInWithEmailAndPassword(email: email, password: password);

 QuerySnapshot<Map<String,dynamic>> querySnapshot=  await firestore.collection("users").where("uid",isEqualTo:  user.user!.uid).get();
final userData =querySnapshot.docs.first.data();
UserModel userModel =UserModel.fromJson(userData);
   return right(userModel);


  }catch(e){
    log("Error when logging in $e");
   return left(e.toString());
  }
}

}