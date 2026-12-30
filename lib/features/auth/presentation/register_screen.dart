<<<<<<< HEAD
import 'package:flutter/material.dart';
import 'package:task10/core/functions/validation_functions.dart';
=======

import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:task10/core/functions/validation_functions.dart';
import 'package:task10/core/responsive.dart';
>>>>>>> e77e7802bc64e3455c34de741c90c2295b31d697
import 'package:task10/core/utils/app_colors.dart';
import 'package:task10/core/widgets/custom_button.dart';
import 'package:task10/features/auth/presentation/widget/custom_addres_auth.dart';
import 'package:task10/features/auth/presentation/widget/custom_build_text_field.dart';
import 'package:task10/features/auth/presentation/widget/custom_signin.dart';
import 'package:task10/features/auth/presentation/widget/custom_signin_with_google.dart';
import 'package:task10/features/auth/presentation/widget/start_auth_screen.dart';

class RegisterScreen extends StatefulWidget {
<<<<<<< HEAD
  const RegisterScreen({super.key});
=======
  RegisterScreen({super.key});
>>>>>>> e77e7802bc64e3455c34de741c90c2295b31d697

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
<<<<<<< HEAD
  final TextEditingController email = TextEditingController();
  final TextEditingController name = TextEditingController();
  final TextEditingController password = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  bool isPasswordVisible = true;
  bool isLoading = false;

  @override
=======
TextEditingController email = TextEditingController();
TextEditingController name = TextEditingController();

TextEditingController password = TextEditingController();
GlobalKey<FormState> formKey = GlobalKey<FormState>();
 bool isPasswordVisible = true;
   bool isLoading = false;
    @override
>>>>>>> e77e7802bc64e3455c34de741c90c2295b31d697
  void dispose() {
    name.dispose();
    email.dispose();
    password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
<<<<<<< HEAD
    return Scaffold(
      backgroundColor: AppColor.white,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) => SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 460),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 24, vertical: 22),
                    child: Form(
                      key: formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Align(
                            alignment: Alignment.centerLeft,
                            child: StartAuthScreen(),
                          ),
                          const SizedBox(height: 22),
                          const CustomAddresAuth(
                            title: 'Register Account',
                            subTitle:
                                'Fill your details or continue with social media',
                          ),
                          const SizedBox(height: 26),
                          CustomBuildTextField(
                            title: 'Your Name',
                            hint: 'xxxxxxxx',
                            controller: name,
                            keyboardType: TextInputType.name,
                            validator: (value) =>
                                ValidationFunctions.validateRequired(
                                    value, 'name'),
                          ),
                          const SizedBox(height: 18),
                          CustomBuildTextField(
                            title: 'Email Address',
                            hint: 'xyz@gmail.com',
                            controller: email,
                            keyboardType: TextInputType.emailAddress,
                            validator: ValidationFunctions.validateEmail,
                          ),
                          const SizedBox(height: 18),
                          CustomBuildTextField(
                            title: 'Password',
                            hint: '........',
                            controller: password,
                            keyboardType: TextInputType.text,
                            obscureText: isPasswordVisible,
                            suffixIcon: IconButton(
                              onPressed: () => setState(() =>
                                  isPasswordVisible = !isPasswordVisible),
                              icon: Icon(
                                isPasswordVisible
                                    ? Icons.visibility_off_outlined
                                    : Icons.visibility_outlined,
                                size: 19,
                                color: AppColor.hintColor,
                              ),
                            ),
                            validator: (value) =>
                                ValidationFunctions.validateMinLength(
                                    value, 8, 'Password'),
                          ),
                          const SizedBox(height: 24),
                          CustomButton(
                            text: 'Sign up',
                            isLoading: isLoading,
                            onTap: isLoading
                                ? null
                                : () {
                                    if (formKey.currentState!.validate()) {
                                      setState(() => isLoading = true);
                                      try {
                                        Navigator.pushReplacementNamed(
                                            context, 'home');
                                      } finally {
                                        if (mounted) {
                                          setState(() => isLoading = false);
                                        }
                                      }
                                    }
                                  },
                          ),
                          const SizedBox(height: 18),
                          const CustomSigninWithGoogle(
                              text: 'Sign up with Google'),
                          const SizedBox(height: 28),
                          CustomSignin(
                            title: 'Already Have Account? ',
                            text: 'Log In',
                            onTap: () =>
                                Navigator.pushNamed(context, 'signIn'),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
=======
      final size = MediaQuery.sizeOf(context);

    final k = screenScale(
      BoxConstraints.tight(size),
    );
    return  Scaffold(
      backgroundColor: AppColor.white,
      body: SafeArea(child: CustomScrollView(slivers:[ SliverFillRemaining(
           hasScrollBody: false,
        child: Padding(
          padding: const EdgeInsets.only(top: 23, right: 20,bottom: 10,left: 20),
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                StartAuthScreen(),
                  SizedBox(height: 11*k,),
                CustomAddresAuth(title: "Register Account", subTitle: "Fill your details or continue with social media",),
                SizedBox(height: 30*k,),
                 CustomBuildTextField(title:"Your Name" , hint: 'xxxxxxxx',
                controller: name,
               keyboardType: TextInputType.name,
               validator:(value) =>
                          ValidationFunctions.validateRequired(value, 'name'), ),
               SizedBox(height: 12*k,),
                CustomBuildTextField(title:"Email Address" , hint: 'xyz@gmail.com',
                controller: email,
               keyboardType: TextInputType.emailAddress,
               validator: ValidationFunctions.validateEmail, ),
               SizedBox(height: 20*k,),
               CustomBuildTextField(title: "Password", hint: "........",
               controller: password,
               keyboardType: TextInputType.text,
               obscureText: isPasswordVisible,
                          suffixIcon: IconButton(
                            onPressed: () {
                              setState(() {
                                isPasswordVisible = !isPasswordVisible;
                              });
                            },
                            icon: Icon(
                              isPasswordVisible
                                  ? Icons.visibility_off_outlined
                                  : Icons.visibility_outlined,
                              size: 15*k,
                              color: AppColor.hintColor,
                            ),
                          ),
               validator:(value) => ValidationFunctions.validateMinLength(
                            value,
                            8,
                            'Password',
                          ),
               ),
        
                SizedBox(height: 30*k,),
                CustomButton(text: "Sign up",
                          isLoading: isLoading,
                          onTap: isLoading
                              ? null
                              : () async {
                                  if (formKey.currentState!.validate()) {
                                    setState(() {
                                      isLoading = true;
                                    });
                                      try {
                                      Navigator.pushReplacementNamed(context, 'home');
                                }
                                      finally{
                                      if (mounted) {
                                        setState(() {
                                          isLoading = false;
                                        });
                                      }
                                    }
                                  }
                                },
                        ),
                        SizedBox(height: 20*k,),
                       CustomSigninWithGoogle(text: "Sign up with Google",),
                        Expanded(child: SizedBox(height: 25*k)),
                         CustomSignin( 
                          title: "Already Have Account? ",
                          text: "Log In",
                             onTap: (){
                          Navigator.pushNamed(context,"signIn" );
                        },
                         ) ])
            
              
            ),
          ),
      ),
      ]),),
    );
  }
}





>>>>>>> e77e7802bc64e3455c34de741c90c2295b31d697
