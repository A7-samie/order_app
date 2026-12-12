import 'dart:developer';

import 'package:animated_snack_bar/animated_snack_bar.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:material_ui/material_ui.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:geocoding/geocoding.dart';
import 'package:go_router/go_router.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:intl/intl.dart';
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
import 'package:orderapp/features/order_screen/model/order_model.dart';


class AddOlderScreen extends StatefulWidget {
  const AddOlderScreen({super.key});

  @override
  State<AddOlderScreen> createState() => _AddOlderScreenState();
}

class _AddOlderScreenState extends State<AddOlderScreen> {
  final formKey =GlobalKey<FormState>();
  TextEditingController orderIdControlar= TextEditingController();
   TextEditingController orderNameControlar =TextEditingController();
      TextEditingController orderArriveDateControlar =TextEditingController();

  LatLng? orderLocation;
  // ignore: non_constant_identifier_names
  LatLng? UserLocation;
  DateTime? orderArriveDate;
  String orderLocationdDetiles="";
  final Geocoding geocoding = Geocoding();

  @override
  void initState() {
    orderIdControlar=TextEditingController();
    orderNameControlar=TextEditingController();
    super.initState();
  }
  @override
  
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body:SingleChildScrollView(
          child: BlocConsumer<OrderCubit,OrderState>(
            listener: (context, state) {
                if(state is SuccessAddingOrder){
                             showAnimatedSnackDialog(context,message: state.message,type:AnimatedSnackBarType.success );
                             orderIdControlar.clear();
                             orderNameControlar.clear();
                             orderArriveDateControlar.clear();
                             orderArriveDate=null;
                             orderLocation=null;
                             UserLocation=null;

              }
              if (state is ErrorAddingOrder){
                                showAnimatedSnackDialog(context,message: state.message,type:AnimatedSnackBarType.error );

              }
            },
            builder: (context, state) {
              if(state is AddingOrderStatus){
                return   Center(child: LoadingWidget(
                  width: 40.w,
                  height: 40.h,
                ));
              }
              return  Form(
              key: formKey,
              child: Padding(
                padding:  EdgeInsets.symmetric(horizontal:22.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                        Center(
                          child: SizedBox(
                              width: 335.w,
                              child: Text(
                                "Create an New Order",
                                style: AppStyles.primaryHeadLinesStyle,
                              ),
                            ),
                        ),
                          const HeightSpace(8),
                          Center(
                            child: SizedBox(
                              width: 335.w,
                              child: Text(
                                "Let’s create your Order.",
                                style: AppStyles.grey12MediumStyle,
                              ),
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
                            HeightSpace(15.h),
                        Text(
                          textAlign: TextAlign.start,
                          "Order ID", style: AppStyles.black16w500Style),
                        const HeightSpace(8),
                        CustomTextField(
                          controller: orderIdControlar,
                          hintText: "Enter Your Order ID",
                          validator: (value) {
                            if (value!.isEmpty) {
                              return "Enter Your  Order ID";
                            }
                            return null;
                          },
                        ),
                            HeightSpace(15.h),
                        Text(
                          textAlign: TextAlign.start,
                          "Order Name", style: AppStyles.black16w500Style),
                        const HeightSpace(8),
                        CustomTextField(
                          controller: orderNameControlar,
                          hintText: "Enter Your Order Name",
                          validator: (value) {
                            if (value!.isEmpty) {
                              return "Enter Your  Order Name";
                            }
                            return null;
                          },
                        ),
                            HeightSpace(15.h),
                        Text(
                          textAlign: TextAlign.start,
                          "Arrivel Date", style: AppStyles.black16w500Style),
                        const HeightSpace(8),
                        CustomTextField(
                          controller: orderArriveDateControlar,
                          readonly: true,
                          hintText: "Enter Your Arrivel Date",
                          validator: (value) {
                            if (value!.isEmpty) {
                              return "Enter Your  Arrivel Date";
                            }
                            return null;
                          },
                          ontap: () {
                            showDatePicker(
                              
                              context: context, firstDate: DateTime.now(), lastDate: DateTime(2029,12,31),initialDate: DateTime.now()).then((value){
                              orderArriveDate=value;
                              if(orderArriveDate != null){
                              String dateFormatted = DateFormat("yyyy-MM-dd").format(orderArriveDate!);
                                orderArriveDateControlar.text =dateFormatted;
                              }
                            });
                         
                          },
                        ),
                                              HeightSpace(10.h),
            
                        Center(
                          child: PrimayButtonWidget(
                            width: 240,
                            height: 50.h,
            
                            icon: Icon(Icons.map_outlined,color: Colors.white,),
                          buttonText: "Select Order Location",
                          onPress: ()async {
                            LatLng? latlng =await context.push<LatLng?>(AppRoutes.placePickerScreen)
                            ;
            
                            if(latlng != null){
                              orderLocation=latlng;
                              List<Placemark> placemarks = await geocoding.placemarkFromCoordinates(orderLocation!.latitude, orderLocation!.longitude);
                              // ignore: prefer_interpolation_to_compose_strings
                              orderLocationdDetiles = placemarks.first.country! + " , "+placemarks.first.locality! +" ," +placemarks.first.street!; 
                              setState(() {
                                
                              });
                            }
                            log(latlng.toString()) ;
                          } ,
                          ),
                        ),
                                              HeightSpace(20.h),
            
                        orderLocationdDetiles.isNotEmpty?Text(orderLocationdDetiles):SizedBox.shrink(),
                        HeightSpace(20.h),
                          PrimayButtonWidget(
                          buttonText: "Create Order",
                          onPress: () {
                               if (formKey.currentState!.validate()) {
                                // ignore: prefer_conditional_assignment
                                if(orderLocation ==null){
                                                                    orderLocation=LatLng(30.946068607243237, 31.52803827142458);

                                }
                                // ignore: prefer_conditional_assignment
                                if(UserLocation ==null){
                                                                    UserLocation=LatLng(30.947161670329944, 31.52969112700523);

                                }
                                // ignore: prefer_conditional_assignment
                                if(orderArriveDate == null){
                                  orderArriveDate=DateTime.now();
                                }
                                // ignore: unused_local_variable
                                OrderModel orderModel =OrderModel(
                                  orderDate:DateFormat("yyyy-MM-dd").format(orderArriveDate!),
                                  orderId: orderIdControlar.text,
                                  orderName: orderNameControlar.text,
                                  orderLat:orderLocation!.latitude,
                                  orderLong: orderLocation!.longitude,
                                  userLat: UserLocation!.latitude,
                                  orderUserId:FirebaseAuth.instance.currentUser!.uid ,
                                  userLong: UserLocation!.longitude,
                                  orderStatus: "Not Started"
                                  );
                                                                    context.read<OrderCubit>().addOrder(order: orderModel);

                             }
                          },
                        ),
                  ],
                ),
              )
            
            );
       
            },
             ),
        ) ,
      ),
    );
  }
}