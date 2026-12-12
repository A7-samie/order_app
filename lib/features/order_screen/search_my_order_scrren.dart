// ignore_for_file: unused_import

import 'package:animated_snack_bar/animated_snack_bar.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:orderapp/core/routing/app_routes.dart';
import 'package:orderapp/core/styling/app_assets.dart';
import 'package:orderapp/core/styling/app_styles.dart';
import 'package:orderapp/core/utils/animated_snack_dialog.dart';
import 'package:orderapp/core/widgets/custom_text_field.dart';
import 'package:orderapp/core/widgets/loading_widget.dart';
import 'package:orderapp/core/widgets/primay_button_widget.dart';
import 'package:orderapp/core/widgets/spacing_widgets.dart';
import 'package:orderapp/features/order_screen/cubit/order_cubit.dart';
import 'package:orderapp/features/order_screen/cubit/order_state.dart';

class SearchMyOrderScreen extends StatefulWidget {
  const SearchMyOrderScreen({super.key});

  @override
  State<SearchMyOrderScreen> createState() => _SearchMyOrderScreenState();
}

class _SearchMyOrderScreenState extends State<SearchMyOrderScreen> {
  final formKey = GlobalKey<FormState>();

  // ignore: non_constant_identifier_names
  late TextEditingController orderIdController;
  // ignore: non_constant_identifier_names
  @override
  void initState() {
    super.initState();

    orderIdController = TextEditingController();
  }

  @override
  void dispose() {
    orderIdController.dispose(); // مهم جداً لمنع تسريب الذاكرة
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: BlocConsumer<OrderCubit, OrderState>(
          listener: (context, state) {
            if (state is ErrorGetingMyOrder) {
              showAnimatedSnackDialog(
                context,
                message: state.message,
                type: AnimatedSnackBarType.error,
              );
            }
            if (state is SuccessGetingMyOrder) {
              showAnimatedSnackDialog(
                context,
                message: "successfully",
                type: AnimatedSnackBarType.success,
              );
              context.push(
                AppRoutes.trackmyorderuserMapScreen,
                extra: state.order,
              );
            }
          },
          builder: (context, state) {
            bool isLoading = state is GetingMyOrderStatus;
            return Padding(
              padding: EdgeInsets.symmetric(horizontal: 22.w),
              child: Form(
                key: formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const HeightSpace(28),
                    SizedBox(
                      width: 335.w,
                      child: Text(
                        "Track Your Order",
                        style: AppStyles.primaryHeadLinesStyle,
                      ),
                    ),
                    const HeightSpace(8),
                    SizedBox(
                      width: 335.w,
                      child: Text(
                        "it's great to see you again",
                        style: AppStyles.grey12MediumStyle,
                      ),
                    ),
                    const HeightSpace(20),
                    Center(
                      child: Image.asset(
                        AppAssets.order,
                        width: 190.w,
                        height: 190.w,
                      ),
                    ),
                    const HeightSpace(32),
                    Text(
                      "Order Id",
                      style: AppStyles.black16w500Style.copyWith(fontSize: 20),
                    ),
                    const HeightSpace(23),
                    CustomTextField(
                      controller: orderIdController,
                      hintText: "Enter by Order Id",
                      validator: (value) {
                        if (value!.isEmpty) {
                          return "Enter Your Order Id";
                        }
                        return null;
                      },
                    ),
                    Spacer(),
                    isLoading
                        ? Center(
                            child: Padding(
                              padding: EdgeInsets.symmetric(vertical: 20.h),
                              child: LoadingWidget(width: 40.w, height: 40.h),
                            ),
                          )
                        : PrimayButtonWidget(
                            buttonText: "Search",
                            onPress: () {
                              if (formKey.currentState!.validate()) {
                                context.read<OrderCubit>().getOrderById(
                                  orderId: orderIdController.text,
                                );
                              }
                            },
                          ),
                    HeightSpace(20.h),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
