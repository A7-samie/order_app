import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import 'package:orderapp/core/styling/app_colors.dart';

class LoadingWidget extends StatelessWidget {
  final double? width;
  final double? height;

  const LoadingWidget({super.key, this.width, this.height});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width ?? MediaQuery.of(context).size.width,
      height: height ?? MediaQuery.of(context).size.height,
      child: Center(
        child: SizedBox(
          
          width: 50.w,
          // ignore: sort_child_properties_last
          child: CircularProgressIndicator(
            color: AppColors.primaryColor,
          ),
          height: 50.w,
        ),
    ));
  }
}
