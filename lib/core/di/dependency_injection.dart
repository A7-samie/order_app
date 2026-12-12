import 'package:get_it/get_it.dart';
import 'package:orderapp/features/auth/repo/auth_repo.dart';
import 'package:orderapp/features/auth/repo/cubit/auth_cubit.dart';
import 'package:orderapp/features/order_screen/cubit/order_cubit.dart';
import 'package:orderapp/features/order_screen/repo/order_repo.dart';

GetIt sl =GetIt.instance;


 Future<void> initDI() async{
  sl.registerSingleton<AuthRepo>(AuthRepo());
  sl.registerSingleton<OrderRepo>(OrderRepo());
  // 
  sl.registerFactory(() =>AuthCubit(sl<AuthRepo>()) );
    sl.registerFactory(() =>OrderCubit(sl<OrderRepo>()) );

 }