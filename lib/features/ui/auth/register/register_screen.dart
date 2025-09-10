import 'package:e_commerce_app/config/di/di.dart';
import 'package:e_commerce_app/core/utils/app_assets.dart';
import 'package:e_commerce_app/core/utils/app_colors.dart';
import 'package:e_commerce_app/core/utils/app_styles.dart';
import 'package:e_commerce_app/core/utils/validators.dart';
import 'package:e_commerce_app/features/ui/auth/register/cubit/register_view_model.dart';
import 'package:e_commerce_app/features/ui/widgets/custom_Elevated_button.dart';
import 'package:e_commerce_app/features/ui/widgets/custom_text_form_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/utils/dialogue_utils.dart';
import '../states/auth_states.dart';

class RegisterScreen extends StatefulWidget {
  RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  bool isPassHidden = true;
  RegisterViewModel viewModel = getIt<RegisterViewModel>();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController rePasswordController = TextEditingController();
  TextEditingController userNameController = TextEditingController();
  TextEditingController mobileController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocListener(
      bloc: viewModel,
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
            message: 'Register Successfully',
            title: 'Success',
            postActionName: 'Ok',
          );
        }
      },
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
                    padding: EdgeInsets.only(top: 46.9.h),
                    child: Text('Full Name', style: AppStyles.medium18White),
                  ),
                  Padding(
                    padding: EdgeInsets.only(top: 24.h),
                    child: CustomTextField(
                      hintText: 'enter your full name',
                      controller: userNameController,
                      enabled: true,
                      filledColor: AppColors.whiteColor,
                      hintStyle: AppStyles.medium14PrimaryDark,
                      boarderSideColor: AppColors.whiteColor,
                      validator: (text) {
                        return AppValidators.validateFullName(
                          userNameController.text,
                        );
                      },
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(top: 32.h),
                    child: Text(
                      'Mobile Number',
                      style: AppStyles.medium18White,
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(top: 24.h),
                    child: CustomTextField(
                      hintText: 'enter your mobile no.',
                      controller: mobileController,
                      enabled: true,
                      filledColor: AppColors.whiteColor,
                      hintStyle: AppStyles.medium14PrimaryDark,
                      boarderSideColor: AppColors.whiteColor,
                      validator: (text) {
                        return AppValidators.validatePhoneNumber(
                          mobileController.text,
                        );
                      },
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(top: 32.h),
                    child: Text(
                      'E-mail address',
                      style: AppStyles.medium18White,
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(top: 24.h),
                    child: CustomTextField(
                      hintText: 'enter your email address',
                      controller: emailController,
                      enabled: true,
                      filledColor: AppColors.whiteColor,
                      hintStyle: AppStyles.medium14PrimaryDark,
                      boarderSideColor: AppColors.whiteColor,
                      validator: (text) {
                        return AppValidators.validateEmail(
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
                      hintText: 'enter your password.',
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
                      obscureText: isPassHidden,
                      obscuringCharacter: '.',
                      suffixIcon: InkWell(
                        onTap: () {
                          isPassHidden = !isPassHidden;
                          setState(() {});
                        },
                        child: isPassHidden
                            ? Image.asset(AppAssets.hidePassIcon)
                            : Icon(Icons.remove_red_eye),
                      ),
                    ),
                  ),

                  Padding(
                    padding: EdgeInsets.only(top: 32.h),
                    child: Text('Re-Password', style: AppStyles.medium18White),
                  ),
                  Padding(
                    padding: EdgeInsets.only(top: 24.h),
                    child: CustomTextField(
                      hintText: 're-enter your password',
                      controller: rePasswordController,
                      enabled: true,
                      filledColor: AppColors.whiteColor,
                      hintStyle: AppStyles.medium14PrimaryDark,
                      boarderSideColor: AppColors.whiteColor,
                      validator: (text) {
                        return AppValidators.validateRePassword(
                          rePasswordController.text,
                          passwordController.text,
                        );
                      },
                      obscureText: isPassHidden,
                      obscuringCharacter: '.',
                      suffixIcon: InkWell(
                        onTap: () {
                          isPassHidden = !isPassHidden;
                          setState(() {});
                        },
                        child: isPassHidden
                            ? Image.asset(AppAssets.hidePassIcon)
                            : const Icon(Icons.remove_red_eye),
                      ),
                    ),
                  ),

                  Padding(
                    padding: EdgeInsets.only(top: 56.h),
                    child: CustomElevatedButton(
                      buttonText: 'Sign up',
                      onPressed: () {
                        viewModel.register(
                          email: emailController.text,
                          password: passwordController.text,
                          name: userNameController.text,
                          rePassword: rePasswordController.text,
                          phone: mobileController.text,
                        );
                      },
                      buttonTextStyle: AppStyles.semi20Primary,
                      buttonColor: AppColors.whiteColor,
                      borderColor: AppColors.transparentColor,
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
