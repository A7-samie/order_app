import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:orderapp/features/order_screen/model/order_model.dart';

class OrderRepo {
  FirebaseFirestore firestore = FirebaseFirestore.instance;
  FirebaseAuth firebaseAuth = FirebaseAuth.instance;

  Future<Either<String, String>> addOrder({required OrderModel order}) async {
    try {
      await firestore.collection("orders").doc().set({
        "order_id": order.orderId,
        "order_Name": order.orderName,
        "order_Lat": order.orderLat,
        "order_Long": order.orderLong,
        "user_Lat": order.userLat,
        "user_Long": order.userLong,
        "order_User_Id": order.orderUserId,
        "order_Date": order.orderDate,
        "order_Status": order.orderStatus,
      });
      log("Account Created successfuly");
      return Right("Order Created successfuly");
    } catch (e) {
      // ignore: prefer_interpolation_to_compose_strings
      log("Error when Creating acount" + e.toString());
      // ignore: prefer_interpolation_to_compose_strings
      return Left("Error when Adding  Order" + e.toString());
    }
  }

  Future<Either<String, List<OrderModel>>> getOrders() async {
    try {
      QuerySnapshot<Map<String, dynamic>> querySnapshot = await firestore
          .collection("orders")
          .where(
            "order_User_Id",
            isEqualTo: FirebaseAuth.instance.currentUser!.uid,
          )
          .get();
      List<OrderModel> orders = [];
      for (var element in querySnapshot.docs) {
        orders.add(OrderModel.fromJson(element.data()));
      }
      return Right(orders);
    } catch (e) {
      log("Error when Getting Order $e");
      return Left("Error when Getting Order $e");
    }
  }

  Future<Either<String, dynamic>> editUserLocation({
    required String orderId,
    required double userLat,
    required double userlong,
  }) async {
    try {
      await firestore
          .collection("orders")
          .where("order_id", isEqualTo: orderId)
          .get()
          .then((value) {
            value.docs.first.reference.update({
              "user_Lat": userLat,
              "user_Long": userlong,
              "order_Status": "on the way",
            });
          });
      return Right("order updated Succussfully");
    } catch (e) {
      return Left("Error when Updating Order $e");
    }
  }

  Future<Either<String, dynamic>> makeStutesDelivery({
    required String orderId,
  }) async {
    try {
      await firestore
          .collection("orders")
          .where("order_id", isEqualTo: orderId)
          .get()
          .then((value) {
            value.docs.first.reference.update({"order_Status": "Deliverd"});
          });
      return Right("order updated Succussfully");
    } catch (e) {
      return Left("Error when Updating Order $e");
    }
  }

  Future<Either<String, OrderModel>> getOrderById({
    required String orderId,
  }) async {
    try {
      DocumentSnapshot<Map<String, dynamic>> querySnapshot = await firestore
          .collection("orders")
          .where("order_id", isEqualTo: orderId)
          .get()
          .then((value) => value.docs.first);
      OrderModel order = OrderModel.fromJson(querySnapshot.data()!);
      return Right(order);
    } catch (e) {
      return Left("there are error$e");
    }
  }
}
