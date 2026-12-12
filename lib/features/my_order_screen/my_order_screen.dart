import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:orderapp/core/routing/app_routes.dart';
import 'package:orderapp/core/styling/app_colors.dart';
import 'package:orderapp/core/widgets/loading_widget.dart';
import 'package:orderapp/core/widgets/primay_button_widget.dart';
import 'package:orderapp/core/widgets/spacing_widgets.dart';
import 'package:orderapp/features/order_screen/cubit/order_cubit.dart';
import 'package:orderapp/features/order_screen/cubit/order_state.dart';
import 'package:orderapp/features/order_screen/model/order_model.dart';

class MyOrderScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<MyOrderScreen> createState() => _MyOrderScreenState();
}

class _MyOrderScreenState extends State<MyOrderScreen> {
  @override
  void initState() {
    context.read<OrderCubit>().getOrders();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primaryColor,
        centerTitle: true,
        title: Text("Order"),
        leading: Container(
          width: 5.w,
          height: 2.h,
          color: AppColors.primaryColor,
        ),
      ),
      body: BlocBuilder<OrderCubit, OrderState>(
        builder: (context, state) {
          if (state is GetingOrderStatus) {
            return Center(
              child: LoadingWidget(width: 40.w, height: 40.h),
            );
          }
          if (state is ErrorGetingOrder) {
            return Center(child: Text(state.message));
          }
          if (state is SuccessGetingOrder) {
            return Padding(
              padding: EdgeInsets.all(8.sp),
              child: RefreshIndicator(
                onRefresh: ()async {
                  context.read<OrderCubit>().getOrders();
                },
                child: ListView.builder(
                  itemCount: state.orders.length,
                
                  itemBuilder: (context, index) {
                    OrderModel order = state.orders[index];
                    return Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Card(
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "oreder_Id: #${order.orderId}",
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                "oreder name: ${order.orderName}",
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                "oreder date: ${order.orderDate}",
                                style: TextStyle(fontSize: 17),
                              ),
                              Text(
                                
                                "oreder status: ${order.orderStatus}",
                                style: TextStyle(
                                  fontSize: 17,
                                  color: Colors.green,
                                ),
                                
                              ),
                             
                              HeightSpace(10.h),
                              PrimayButtonWidget(
                                buttonText: "Start Order",
                                onPress: () {
                                  GoRouter.of(context).pushNamed(
                                    AppRoutes.orderTrackMapScreen,
                                    extra: order,
                                  );
                                },
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            );
          }
          return SizedBox.shrink();
        },
      ),
    );
  }
}
