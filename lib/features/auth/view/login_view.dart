import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:hungry/core/constants/app_colors.dart';
import 'package:hungry/core/network/api_error.dart';
import 'package:hungry/features/auth/data/auth_repo.dart';
import 'package:hungry/features/auth/view/singup_view.dart';
import 'package:hungry/root.dart';
import 'package:hungry/shared/custom_app_button.dart';
import 'package:hungry/shared/custom_text.dart';
import 'package:hungry/shared/custom_text_form_filed.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool isLoading = false;
  AuthRepo authRepo = AuthRepo();
  Future<void> login() async {
    setState(() => isLoading = true);
    if (_formKey.currentState!.validate()) {
      try {
        final user = await authRepo.login(
          emailController.text.trim(),
          passwordController.text.trim(),
        );

        if (user != null) {
          setState(() => isLoading = false);
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => Root()),
          );
        } else {
          setState(() => isLoading = false);
        }
      } catch (e) {
        setState(() => isLoading = false);
        String errMessage = "unhandledErro in login";
        if (e is ApiError) errMessage = e.toString();
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: CustomText(text: errMessage)));
      }
    } else {
      setState(() => isLoading = false);
    }
  }

  @override
  void initState() {
    emailController.text = "wahex56011@coswz.com";
    passwordController.text = "123456789";
    super.initState();
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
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
            child: Form(
              key: _formKey,
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Gap(200),

                    SvgPicture.asset(
                      'assets/logo/hungry.svg',
                      color: AppColors.primary,
                    ),

                    Gap(10),

                    CustomText(
                      text: 'Welcome back — discover fast food',
                      fontSize: 13.0,
                      fontWeight: FontWeight.w500,
                    ),

                    Gap(100),

                    Expanded(
                      child: SingleChildScrollView(
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 16),
                          decoration: BoxDecoration(
                            color: AppColors.primary,
                            borderRadius: BorderRadius.vertical(
                              top: Radius.circular(16),
                            ),
                          ),
                          child: Column(
                            children: [
                              Gap(50),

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
                                    // showAboutDialog(
                                    //   context: context,
                                    //   children: [Text('Please enter a valid email')],
                                    // );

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

                              isLoading
                                  ? CupertinoActivityIndicator(
                                      color: Colors.white,
                                    )
                                  : CustomAppButton(
                                      btnColor: AppColors.primary,
                                      borderColor: Colors.white,
                                      width: double.infinity,
                                      textColor: Colors.white,
                                      height: 50,
                                      child: CustomText(
                                        text: 'Login',
                                        fontSize: 20,
                                        color: Colors.white,
                                      ),
                                      onTap: () {
                                        //   if (_formKey.currentState!.validate()) {
                                        //     showAboutDialog(
                                        //       context: context,
                                        //       children: [
                                        //         Text(
                                        //           'Email: ${emailController.text}\nPassword: ${passwordController.text}',
                                        //         ),
                                        //       ],
                                        //     );
                                        //   }
                                        login();
                                      },
                                    ),

                              Gap(20),

                              CustomAppButton(
                                btnColor: Colors.grey.shade300,
                                width: double.infinity,
                                height: 50,
                                child: CustomText(
                                  text: 'Create a New Account',
                                  fontSize: 20,
                                  color: AppColors.primary,
                                ),
                                onTap: () {
                                  Navigator.pushReplacement(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) {
                                        return SingupView();
                                      },
                                    ),
                                  );
                                  // login();
                                },
                              ),

                              Gap(20),

                              GestureDetector(
                                onTap: () {
                                  Navigator.pushReplacement(
                                    context,
                                    MaterialPageRoute(builder: (_) => Root()),
                                  );
                                },
                                child: CustomText(
                                  text: 'Containue As a Gest',
                                  color: Colors.grey.shade400,
                                ),
                              ),
                              Gap(100),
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


//  Fix Expanded Exception in loginView 


                        // Gap(12),
                        // Row(
                        //   mainAxisAlignment: MainAxisAlignment.center,
                        //   children: [
                        //     TextButton(
                        //       onPressed: () {
                        //         ScaffoldMessenger.of(context).showSnackBar(
                        //           const SnackBar(
                        //             content: Text('Forgot password tapped'),
                        //           ),
                        //         );
                        //       },
                        //       child: const Text(
                        //         'Forgot password?',
                        //         style: TextStyle(color: Colors.white),
                        //       ),
                        //     ),
                        //     const SizedBox(width: 8),
                        //     TextButton(
                        //       onPressed: () {
                        //
                        //       },
                        //       child: const Text(
                        //         'Create account',
                        //         style: TextStyle(color: Colors.white),
                        //       ),
                        //     ),
                        //   ],
                        // ),