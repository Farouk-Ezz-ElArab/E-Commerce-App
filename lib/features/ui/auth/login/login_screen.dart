import 'package:e_commerce_app/config/di/di.dart';
import 'package:e_commerce_app/core/utils/app_assets.dart';
import 'package:e_commerce_app/core/utils/app_colors.dart';
import 'package:e_commerce_app/core/utils/app_routes.dart';
import 'package:e_commerce_app/core/utils/app_styles.dart';
import 'package:e_commerce_app/core/utils/dialogue_utils.dart';
import 'package:e_commerce_app/core/utils/validators.dart';
import 'package:e_commerce_app/features/ui/auth/login/cubit/login_view_model.dart';
import 'package:e_commerce_app/features/ui/auth/states/auth_states.dart';
import 'package:e_commerce_app/features/ui/widgets/custom_Elevated_button.dart';
import 'package:e_commerce_app/features/ui/widgets/custom_text_form_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LoginScreen extends StatefulWidget {
  LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool isHidden = true;
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  LoginViewModel viewModel = getIt<LoginViewModel>();

  @override
  Widget build(BuildContext context) {
    return BlocListener<LoginViewModel, AuthStates>(
      listener: (context, state) {
        if (state is AuthLoadingState) {
          DialogUtils.showLoading(context: context, loadingText: 'Waiting...');
        } else if (state is AuthErrorState) {
          DialogUtils.hideLoading(context: context);
          DialogUtils.showMessage(
            context: context,
            message: state.message,
            title: 'Error',
            postActionName: 'Ok',
          );
        } else if (state is AuthSuccessState) {
          DialogUtils.hideLoading(context: context);
          DialogUtils.showMessage(
            context: context,
            message: 'Login Successfully',
            title: 'Success',
            postActionName: 'Ok',
          );
        }
      },
      bloc: viewModel,
      child: Scaffold(
        backgroundColor: AppColors.primaryColor,
        body: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Form(
              key: viewModel.formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Image.asset(AppAssets.routeAuthTopLogo),
                  Padding(
                    padding: EdgeInsets.only(top: 86.9.h),
                    child: Text(
                      'Welcome Back To Route',
                      style: AppStyles.semi24White,
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(top: 8.h),
                    child: Text(
                      'Please sign in with your mail',
                      style: AppStyles.light16White,
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(top: 40.h),
                    child: Text('User Name', style: AppStyles.medium18White),
                  ),
                  Padding(
                    padding: EdgeInsets.only(top: 24.h),
                    child: CustomTextField(
                      hintText: 'enter your name',
                      controller: emailController,
                      enabled: true,
                      filledColor: AppColors.whiteColor,
                      hintStyle: AppStyles.medium14PrimaryDark,
                      boarderSideColor: AppColors.whiteColor,
                      validator: (text) {
                        return AppValidators.validateFullName(
                          emailController.text,
                        );
                      },
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(top: 32.h),
                    child: Text('Password', style: AppStyles.medium18White),
                  ),
                  Padding(
                    padding: EdgeInsets.only(top: 24.h),
                    child: CustomTextField(
                      hintText: 'enter your password',
                      controller: passwordController,
                      enabled: true,
                      filledColor: AppColors.whiteColor,
                      hintStyle: AppStyles.medium14PrimaryDark,
                      boarderSideColor: AppColors.whiteColor,
                      validator: (text) {
                        return AppValidators.validatePassword(
                          passwordController.text,
                        );
                      },
                      obscureText: isHidden,
                      obscuringCharacter: '.',
                      suffixIcon: InkWell(
                        onTap: () {
                          isHidden = !isHidden;
                          setState(() {});
                        },
                        child: isHidden
                            ? Image.asset(AppAssets.hidePassIcon)
                            : Icon(Icons.remove_red_eye),
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(top: 16.h),
                    child: Row(
                      children: [
                        Spacer(),
                        TextButton(
                          onPressed: () {},
                          child: Text(
                            'Forgot password',
                            style: AppStyles.medium18White,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(top: 58.h),
                    child: CustomElevatedButton(
                      buttonText: 'Login',
                      onPressed: () {
                        viewModel.login(
                          email: emailController.text,
                          password: passwordController.text,
                        );
                      },
                      buttonTextStyle: AppStyles.semi20Primary,
                      buttonColor: AppColors.whiteColor,
                      borderColor: AppColors.transparentColor,
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(top: 32.h),
                    child: Row(
                      children: [
                        Expanded(
                          child: GestureDetector(
                            onTap: () => Navigator.pushNamed(
                              context,
                              AppRoutes.registerRoute,
                            ),
                            child: Text(
                              'Don\'t have an account? Create Account',
                              style: AppStyles.medium18White,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
