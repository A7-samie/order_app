

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:orderapp/core/di/dependency_injection.dart';
import 'package:orderapp/core/routing/app_routes.dart';
import 'package:orderapp/features/my_order_screen/my_order_screen.dart';
import 'package:orderapp/features/order_screen/add_older_screen.dart';
import 'package:orderapp/features/order_screen/cubit/order_cubit.dart';
import 'package:orderapp/features/order_screen/model/order_model.dart';
import 'package:orderapp/features/order_screen/order_track_map_screen/order_track_map_screen.dart';
import 'package:orderapp/features/order_screen/place_picker_screen.dart';
import 'package:orderapp/features/auth/login_screen.dart';
import 'package:orderapp/features/auth/register_screen.dart';
import 'package:orderapp/features/auth/repo/cubit/auth_cubit.dart';
import 'package:orderapp/features/home/home_screen.dart';
import 'package:orderapp/features/order_screen/search_my_order_scrren.dart';
import 'package:orderapp/features/order_screen/track_my_order_user_Map_Screen.dart';
import 'package:orderapp/features/splash_screen/splash_screen.dart';

class RouterGenerationConfig {
  static GoRouter goRouter =
      GoRouter(initialLocation: AppRoutes.splashScreen, routes: [
    GoRoute(
      name: AppRoutes.splashScreen,
      path: AppRoutes.splashScreen,
      builder: (context, state) => const SplashScreen(),
    ),
    GoRoute(
      name: AppRoutes.loginScreen,
      path: AppRoutes.loginScreen,
      builder: (context, state) => BlocProvider(
        create: (context) => sl<AuthCubit>(),
        child: const LoginScreen()),
    ),
    GoRoute(
      name: AppRoutes.registerScreen,
      path: AppRoutes.registerScreen,
      builder: (context, state) => BlocProvider(
        create: (context) => sl<AuthCubit>(),

        child: const RegisterScreen()),
    ),
       GoRoute(
      name: AppRoutes.homeScreen,
      path: AppRoutes.homeScreen,
      builder: (context, state) => const HomeScreen(),),

       GoRoute(
      name: AppRoutes.addOrderScreen,
      path: AppRoutes.addOrderScreen,
      builder: (context, state) => BlocProvider(
        create: (context) => sl<OrderCubit>(),
        child: const AddOlderScreen()),
    ),

      GoRoute(
      name: AppRoutes.placePickerScreen,
      path: AppRoutes.placePickerScreen,
      builder: (context, state) => const PlacePickerScreen(),
    ),
      GoRoute(
      name: AppRoutes.orderScreen,
      path: AppRoutes.orderScreen,
      builder: (context, state) => BlocProvider(
        create: (context) => sl<OrderCubit>(),
        child: const MyOrderScreen()),
    ),
 GoRoute(
      name: AppRoutes.orderTrackMapScreen,
      path: AppRoutes.orderTrackMapScreen,
      builder: (context, state) {
        OrderModel order=state.extra as OrderModel;
        return BlocProvider(
        create: (context) => sl<OrderCubit>(),
        child:  OrderTrackMapScreen(order: order,));
      } 
    ),
   GoRoute(
      name: AppRoutes.searchmyorderScreen,
      path: AppRoutes.searchmyorderScreen,
      builder: (context, state) {
return BlocProvider(create: (context)=> sl<OrderCubit>(),

child: SearchMyOrderScreen(),);
      }
        ),

          GoRoute(
      name: AppRoutes.trackmyorderuserMapScreen,
      path: AppRoutes.trackmyorderuserMapScreen,
      builder: (context, state) {
        OrderModel order= state.extra as OrderModel ;
return BlocProvider(create: (context)=> sl<OrderCubit>(),

child: TrackMyOrderUserMapScreen(order: order,),);
      }
        ),

  ]);
}
