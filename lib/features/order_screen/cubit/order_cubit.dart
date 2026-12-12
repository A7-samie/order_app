// ignore_for_file: non_constant_identifier_names, avoid_types_as_parameter_names, unused_import

import 'dart:io';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:orderapp/features/order_screen/cubit/order_state.dart';
import 'package:orderapp/features/order_screen/model/order_model.dart';
import 'package:orderapp/features/order_screen/repo/order_repo.dart';

class OrderCubit extends Cubit<OrderState> {
  OrderCubit(this._orderRepo) : super(OrderInitial());
  // ignore: unused_field
  final OrderRepo _orderRepo;

  void addOrder({required OrderModel order}) async {
    emit(AddingOrderStatus());
    final result = await _orderRepo.addOrder(order: order);
    return result.fold(
      (error) {
        emit(ErrorAddingOrder(error));
      },
      (success) {
        // ignore: unnecessary_string_interpolations
        emit(SuccessAddingOrder("$success"));
      },
    );
  }

  void getOrders() async {
    emit(GetingOrderStatus());
    final result = await _orderRepo.getOrders();
    return result.fold(
      (error) {
        emit(ErrorGetingOrder(error));
      },
      (success) {
        emit(SuccessGetingOrder(success));
      },
    );
  }

  void sendserNewLocation({
    required String orderId,
    required double userLat,
    required double userlong,
  }) async {
    emit(GetingOrderStatus());
    await _orderRepo.editUserLocation(
      orderId: orderId,
      userLat: userLat,
      userlong: userlong,
    );
  }

  void makeOrderDeliverdStutes({required String orderId}) async {
    emit(GetingOrderStatus());
    final result = await _orderRepo.makeStutesDelivery(orderId: orderId);
    return result.fold((error) {}, (success) {
      emit(OrderDeliverdStates(success));
    });
  }

  // ignore: strict_top_level_inference
  void getOrderById({required String orderId}) async {
    emit(GetingMyOrderStatus());
    final result = await _orderRepo.getOrderById(orderId: orderId);
    return result.fold(
      (error) {
        emit(ErrorGetingMyOrder(error));
      },
      (success) {
        emit(SuccessGetingMyOrder(success));
      },
    );
  }
}
