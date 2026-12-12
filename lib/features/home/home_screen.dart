
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:orderapp/core/routing/app_routes.dart';
import 'package:orderapp/core/styling/app_colors.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primaryColor,
        centerTitle: true,
        title: Text("home"),
        leading: Container(
          width: 5.w,
          height: 2.h,
          color: AppColors.primaryColor,),
      ),
      body: Padding(padding: EdgeInsets.all(8.sp),
      child: GridView(gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2,
      mainAxisSpacing: 8.sp,crossAxisSpacing: 8.sp,
      ),
      children: [
        InkWell(onTap: () {
                    GoRouter.of(context).pushNamed(AppRoutes.orderScreen);

        },
        child: Container(
          margin: EdgeInsets.all(8.sp),
          decoration: BoxDecoration(
            color: AppColors.primaryColor,
            borderRadius: BorderRadius.circular(8.sp)
                      ),
        child: Center(
          child: Text("Order",style: TextStyle(color: Colors.white,fontSize: 20.sp,
          fontWeight: FontWeight.bold
          ),),
        ),),
        ),
         InkWell(onTap: () {
          GoRouter.of(context).pushNamed(AppRoutes.addOrderScreen);
          
        },
        child: Container(
          margin: EdgeInsets.all(8.sp),
          decoration: BoxDecoration(
            color: AppColors.primaryColor,
            borderRadius: BorderRadius.circular(8.sp)
                      ),
        child: Center(
          child: Text("Add Order",style: TextStyle(color: Colors.white,fontSize: 20.sp,
          fontWeight: FontWeight.bold
          ),),
        ),),
        )
      ]
      ),
      
      ),
    );
  }
}