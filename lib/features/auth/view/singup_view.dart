import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:hungry/core/constants/app_colors.dart';
import 'package:hungry/core/network/api_error.dart';
import 'package:hungry/features/auth/data/auth_repo.dart';
import 'package:hungry/features/auth/view/login_view.dart';
import 'package:hungry/root.dart';
import 'package:hungry/shared/custom_app_button.dart';
import 'package:hungry/shared/custom_snack_bar.dart';
import 'package:hungry/shared/custom_text.dart';
import 'package:hungry/shared/custom_text_form_filed.dart';

class SingupView extends StatefulWidget {
  const SingupView({super.key});

  @override
  State<SingupView> createState() => _SingupViewState();
}

class _SingupViewState extends State<SingupView> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();
  final TextEditingController nameController = TextEditingController();

  bool isLoading = false;
  AuthRepo authRepo = AuthRepo();
  Future<void> register() async {
    if (_formKey.currentState!.validate()) {
      try {
        setState(() => isLoading = true);
        final user = await authRepo.signup(
          nameController.text.trim(),
          emailController.text.trim(),
          passwordController.text.trim(),
        );
        if (user != null) {
          Navigator.push(context, MaterialPageRoute(builder: (c) => Root()));
        }
        setState(() => isLoading = false);
      } catch (e) {
        setState(() => isLoading = false);
        String errMsg = 'Error in Register';
        if (e is ApiError) {
          errMsg = e.toString();
        }
        ScaffoldMessenger.of(context).showSnackBar(customSnack(errMsg));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Scaffold(
          backgroundColor: Colors.white,
          body: SafeArea(
            bottom: false,
            child: Center(
              child: Form(
                key: _formKey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Gap(100),
                    Column(
                      children: [
                        SvgPicture.asset(
                          'assets/logo/hungry.svg',
                          color: AppColors.primary,
                        ),

                        Gap(10),

                        CustomText(
                          text: 'Welcome To Our Food App',
                          color: Colors.grey.shade800,
                        ),
                      ],
                    ),

                    Gap(150),

                    Expanded(
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 20),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.vertical(
                            top: Radius.circular(16),
                          ),
                          color: AppColors.primary,
                        ),
                        child: SingleChildScrollView(
                          child: Column(
                            children: [
                              Gap(50),
                              CustomTextFormField(
                                hintText: 'Name',
                                controller: nameController,
                                validator: (value) {
                                  if (value.toString().isEmpty) {
                                    return 'Please enter your name';
                                  }
                                  return null;
                                },
                              ),

                              Gap(20),

                              CustomTextFormField(
                                hintText: 'Email',
                                controller: emailController,
                                validator: (value) {
                                  if (value.toString().isEmpty) {
                                    return 'Please enter your email';
                                  }
                                  final emailReg = RegExp(
                                    r'^[^@\s]+@[^@\s]+\.[^@\s]+$',
                                  );
                                  if (!emailReg.hasMatch(value.toString())) {
                                    return 'Please enter a valid email';
                                  }
                                  return null;
                                },
                              ),

                              Gap(20),

                              CustomTextFormField(
                                hintText: 'Password',
                                controller: passwordController,
                                validator: (value) {
                                  if (value.toString().isEmpty) {
                                    return 'Please enter your password';
                                  }
                                  if (value.toString().length < 6) {
                                    showAboutDialog(
                                      context: context,
                                      children: [
                                        Text(
                                          'Password must be at least 6 characters',
                                        ),
                                      ],
                                    );
                                  }
                                  return null;
                                },
                              ),

                              Gap(50),

                              // CustomTextFormField(
                              //   hintText: 'Confirm Password',
                              //   controller: confirmPasswordController,
                              //   validator: (value) {
                              //     if (value.toString().isEmpty)
                              //       return 'Please enter your password';
                              //     if (value.toString().length < 6) {
                              //       showAboutDialog(
                              //         context: context,
                              //         children: [
                              //           Text(
                              //             'Password must be at least 6 characters',
                              //           ),
                              //         ],
                              //       );
                              //     }
                              //     if (value.toString() != passwordController.text) {
                              //       return 'Passwords do not match';
                              //     }
                              //     return null;
                              //   },
                              // ),
                              // Gap(30),
                              CustomAppButton(
                                btnColor: AppColors.primary,
                                borderColor: Colors.white,
                                width: double.infinity,

                                height: 50,
                                onTap: register,
                                child: CustomText(
                                  text: 'Sign Up',
                                  fontSize: 20,
                                  color: Colors.white,
                                ),
                                // {
                                //   if (_formKey.currentState!.validate()) {
                                //     showAboutDialog(
                                //       context: context,
                                //       children: [Text('Signup successful')],
                                //     );
                                //   }
                                // },
                              ),

                              Gap(20),

                              CustomAppButton(
                                btnColor: Colors.grey.shade300,
                                width: double.infinity,
                                height: 50,
                                child: CustomText(
                                  text: 'Go to Login !!',
                                  fontSize: 20,
                                  color: AppColors.primary,
                                ),
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) {
                                        return LoginView();
                                      },
                                    ),
                                  );
                                },
                              ),
                              Gap(150),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
