// ignore_for_file: non_constant_identifier_names

import 'package:animated_snack_bar/animated_snack_bar.dart';
import 'package:material_ui/material_ui.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:orderapp/core/routing/app_routes.dart';
import 'package:orderapp/core/styling/app_assets.dart';
import 'package:orderapp/core/styling/app_colors.dart';
import 'package:orderapp/core/styling/app_styles.dart';
import 'package:orderapp/core/utils/animated_snack_dialog.dart';
import 'package:orderapp/core/widgets/custom_text_field.dart';
import 'package:orderapp/core/widgets/loading_widget.dart';
import 'package:orderapp/core/widgets/primay_button_widget.dart';
import 'package:orderapp/core/widgets/spacing_widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:orderapp/features/auth/repo/cubit/auth_cubit.dart';
import 'package:orderapp/features/auth/repo/cubit/auth_state.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final formKey = GlobalKey<FormState>();
  late TextEditingController email;
  late TextEditingController username;
  late TextEditingController password;
  late TextEditingController confirmPassword;
   bool _Ispassword =true ;
      bool _Ispassword2 = true;


  @override
  void initState() {
    super.initState();
    username = TextEditingController();
    password = TextEditingController();
    email = TextEditingController();
    confirmPassword = TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: SingleChildScrollView(
          child: BlocConsumer<AuthCubit,AuthState>(
            listener: (context, state) {
              if(state is Authsuccess){
                showAnimatedSnackDialog(context,message: state.message,type:AnimatedSnackBarType.success );
                GoRouter.of(context).pushNamed(AppRoutes.loginScreen);
                username.clear();
                password.clear();
                email.clear();
                confirmPassword.clear();
              }
              if (state is AuthError){
                showAnimatedSnackDialog(context,message: state.message,type:AnimatedSnackBarType.error );
              }
            },
            builder: (context, state) {
              if(state is AuthLoding){
                return Center(child: LoadingWidget(
                  width: 40.w,
                  height: 40.h,
                ));
              }
              return    Padding(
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
                        "Create an account",
                        style: AppStyles.primaryHeadLinesStyle,
                      ),
                    ),
                    const HeightSpace(8),
                    SizedBox(
                      width: 335.w,
                      child: Text(
                        "Let’s create your account.",
                        style: AppStyles.grey12MediumStyle,
                      ),
                    ),
                    const HeightSpace(20),
                    Center(
                      child: Image.asset(
                        AppAssets.logo,
                        width: 190.w,
                        height: 190.w,
                      ),
                    ),
                    const HeightSpace(32),
                    Text("User Name", style: AppStyles.black16w500Style),
                    const HeightSpace(8),
                    CustomTextField(
                      controller: username,
                      hintText: "Enter Your User Name",
                      validator: (value) {
                        if (value!.isEmpty) {
                          return "Enter Your User Name";
                        }
                        return null;
                      },
                    ),
                    const HeightSpace(16),
                    Text("Email", style: AppStyles.black16w500Style),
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
                      isPassword: _Ispassword,
                      hintText: "Enter Your Password",
                      controller: password,
                      suffixIcon:  InkWell(
                        onTap: () {
                         setState(() {
                            _Ispassword=!_Ispassword;
                         });
                        },
                        child: Icon(
                         _Ispassword ? Icons.remove_red_eye :Icons.visibility_off,
                          color: AppColors.greyColor,
                          size: 20.sp,
                        ),
                      ),
                      validator: (value) {
                        if (value!.isEmpty) {
                          return "Enter Your Password";
                        }
                        if (value.length < 8) {
                          return "Password must be at least 8 characters";
                        }
                        return null;
                      },
                    ),
                    const HeightSpace(16),
                    Text("Confirm Password", style: AppStyles.black16w500Style),
                    const HeightSpace(8),
                    CustomTextField(
                      isPassword:    _Ispassword2 ,

                      hintText: "Enter Your Password",
                      controller: confirmPassword,
                      suffixIcon:  InkWell(
                        onTap: () {
                         setState(() {
                            _Ispassword2=!_Ispassword2;
                         });
                        },
                        child: Icon(
                         _Ispassword ? Icons.remove_red_eye :Icons.visibility_off,
                          color: AppColors.greyColor,
                          size: 20.sp,
                        ),
                      ),
                      validator: (value) {
                        if (value!.isEmpty) {
                          return "Enter Your Password";
                        }
                        if (value.length < 8) {
                          return "Password must be at least 8 characters";
                        }
                        if (value != password.text) {
                          return "Password does not match";
                        }
                        return null;
                      },
                    ),
                    const HeightSpace(55),
                    PrimayButtonWidget(
                      buttonText: "Create Account",
                      onPress: () {
                           if (formKey.currentState!.validate()) {
                            context.read<AuthCubit>().register(email: email.text, username: username.text, password: password.text);
                         }
                      },
                    ),
                    const HeightSpace(8),
                    Center(
                      child: InkWell(
                        onTap: () {
                          context.pop();
                        },
                        child: RichText(
                          text: TextSpan(
                            text: "Do you have account? ",
                            style: AppStyles.black16w500Style
                                .copyWith(color: AppColors.secondaryColor),
                            children: [
                              TextSpan(
                                  text: "Login",
                                  style: AppStyles.black15BoldStyle)
                            ],
                          ),
                        ),
                      ),
                    ),
                    const HeightSpace(16),
                  ],
                ),
              ),
            );
            },
          
          ),
        ),
      ),
    );
  }
}
