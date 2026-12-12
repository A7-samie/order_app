import 'package:orderapp/features/order_screen/model/order_model.dart';

abstract class OrderState {}

  class OrderInitial extends OrderState{}

class AddingOrderStatus extends OrderState{

}

class SuccessAddingOrder extends OrderState{
 final String message;
  SuccessAddingOrder( this.message);

}
class ErrorAddingOrder extends OrderState{
  final String message;
  ErrorAddingOrder(this.message);
}
// =================================

class GetingOrderStatus extends OrderState{

}

class SuccessGetingOrder extends OrderState{
 final List<OrderModel> orders;
  SuccessGetingOrder( this.orders);

}
class ErrorGetingOrder extends OrderState{
  final String message;
  ErrorGetingOrder(this.message);
}


class OrderDeliverdStates extends OrderState{
   final String message;
  OrderDeliverdStates(this.message);
}
// =======================

class GetingMyOrderStatus extends OrderState{

}

class SuccessGetingMyOrder extends OrderState{
 final OrderModel order;
  SuccessGetingMyOrder( this.order);

}
class ErrorGetingMyOrder extends OrderState{
  final String message;
  ErrorGetingMyOrder(this.message);
}