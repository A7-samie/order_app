import 'package:animated_snack_bar/animated_snack_bar.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:orderapp/core/routing/app_routes.dart';
import 'package:orderapp/core/styling/app_assets.dart';
import 'package:orderapp/core/styling/app_colors.dart';
import 'package:orderapp/core/styling/app_styles.dart';
import 'package:orderapp/core/utils/animated_snack_dialog.dart';
import 'package:orderapp/core/widgets/custom_text_field.dart';
import 'package:orderapp/core/widgets/loading_widget.dart';
import 'package:orderapp/core/widgets/primay_button_widget.dart';
import 'package:orderapp/core/widgets/spacing_widgets.dart';
import 'package:orderapp/features/auth/repo/cubit/auth_cubit.dart';
import 'package:orderapp/features/auth/repo/cubit/auth_state.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final formKey = GlobalKey<FormState>();
  late TextEditingController email;
  late TextEditingController password;
  // ignore: non_constant_identifier_names
  bool _Ispassword = true;
  @override
  void initState() {
    super.initState();

    email = TextEditingController();
    password = TextEditingController();
  }

  @override
  void dispose() {
    email.dispose();
    password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: BlocConsumer<AuthCubit, AuthState>(
          listener: (context, state) {
            if (state is Authsuccess) {
              showAnimatedSnackDialog(
                context,
                message: state.message,
                type: AnimatedSnackBarType.success,
              );
              GoRouter.of(context).pushNamed(AppRoutes.homeScreen);
              password.clear();
              email.clear();
            }
            if (state is AuthError) {
              showAnimatedSnackDialog(
                context,
                message: state.message,
                type: AnimatedSnackBarType.error,
              );
            }
          },
          builder: (context, state) {
            if (state is AuthLoding) {
              return Center(
                child: LoadingWidget(width: 40.w, height: 40.h),
              );
            }
            return SingleChildScrollView(
              child: Padding(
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
                          "Login To Your Account",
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
                      Text("Email", style: AppStyles.black16w500Style),
                      const HeightSpace(8),
                      CustomTextField(
                        controller: email,
                        hintText: "Enter Your Email",
                        validator: (value) {
                          if (value!.isEmpty) {
                            return "Enter Your Email";
                          }
                          return null;
                        },
                      ),
                      const HeightSpace(16),
                      Text("Password", style: AppStyles.black16w500Style),
                      const HeightSpace(8),
                      CustomTextField(
                        hintText: "Enter Your Password",
                        controller: password,
                        isPassword: _Ispassword,
                        suffixIcon: InkWell(
                          onTap: () {
                            setState(() {
                              _Ispassword = !_Ispassword;
                            });
                          },
                          child: Icon(
                            _Ispassword
                                ? Icons.remove_red_eye
                                : Icons.visibility_off,
                            color: AppColors.greyColor,
                            size: 20.sp,
                          ),
                        ),
                        validator: (value) {
                          if (value!.isEmpty) {
                            return "Enter Your Password";
                          }
                          if (value.length < 6) {
                            return "Password must be at least 6 characters";
                          }
                          return null;
                        },
                      ),
                      const HeightSpace(55),
                      PrimayButtonWidget(
                        buttonText: "Sign in",
                        onPress: () {
                          if (formKey.currentState!.validate()) {
                            context.read<AuthCubit>().login(
                              email: email.text,
                              password: password.text,
                            );
                          }
                        },
                      ),

                      
                      const HeightSpace(10),
                      Center(
                        child: GestureDetector(
                          onTap: () {
                            context.pushNamed(AppRoutes.registerScreen);
                          },
                          child: RichText(
                            text: TextSpan(
                              text: "Don't have an account? ",
                              style: AppStyles.black16w500Style.copyWith(
                                color: AppColors.secondaryColor,
                              ),
                              children: [
                                TextSpan(
                                  text: "Join",
                                  style: AppStyles.black15BoldStyle,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                                            const HeightSpace(20),

                      PrimayButtonWidget(
                        buttonColor: Colors.lightBlueAccent,
                        buttonText: "Track My Order",
                        onPress: () {
                        context.pushNamed(AppRoutes.searchmyorderScreen);
                          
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
}
