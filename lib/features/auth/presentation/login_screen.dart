import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:task10/core/const/constant_data.dart';
import 'package:task10/core/functions/shoeSnackBar.dart';
import 'package:task10/core/functions/validation_functions.dart';
import 'package:task10/core/responsive.dart';
import 'package:task10/core/services/api_constants.dart';
import 'package:task10/core/services/shared_preferences_service.dart';
import 'package:task10/core/utils/app_colors.dart';
import 'package:task10/core/utils/app_text_style.dart';
import 'package:task10/core/widgets/custom_button.dart';
import 'package:task10/features/auth/presentation/repos/login_repo.dart';
import 'package:task10/features/auth/presentation/repos/login_repo_impl.dart';
import 'package:task10/features/auth/presentation/widget/custom_addres_auth.dart';
import 'package:task10/features/auth/presentation/widget/custom_build_text_field.dart';
import 'package:task10/features/auth/presentation/widget/custom_signin.dart';
import 'package:task10/features/auth/presentation/widget/custom_signin_with_google.dart';
import 'package:task10/features/auth/presentation/widget/start_auth_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController username = TextEditingController();
  final TextEditingController password = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final LoginRepo loginRepo = LoginRepoImpl();

  bool isPasswordVisible = true;
  bool isLoading = false;

  @override
  void dispose() {
    username.dispose();
    password.dispose();
    super.dispose();
  }

  Future<void> login(String username, String password) async {
    setState(() {
      isLoading = true;
    });
    try {
      final response = await loginRepo.login(username, password);
      ConstantData.userToken =
          await SharedPreferencesService.getStringValue(PrefKey.token) ?? '';
      if (ConstantData.userToken != '' && mounted) {
        Navigator.pushReplacementNamed(context, 'home');
      }
    } on Exception catch (e) {
      if (mounted) {
        shoeSnackBar(context, '$e');
      }
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
      final size = MediaQuery.sizeOf(context);

    final k = screenScale(
      BoxConstraints.tight(size),
    );
    return Scaffold(
      backgroundColor: AppColor.white,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverFillRemaining(
              hasScrollBody: false,
              child: Padding(
                padding: const EdgeInsets.only(
                  top: 23,
                  right: 20,
                  bottom: 10,
                  left: 20,
                ),
                child: Form(
                  key: formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      StartAuthScreen(),
                      SizedBox(height: 11*k),
                      CustomAddresAuth(
                        title: "Hello Again!",
                        subTitle:
                            "Fill your details or continue with social media",
                      ),
                      SizedBox(height: 30*k),
                      CustomBuildTextField(
                        title: "Email Address",
                        hint: 'xyz@gmail.com',
                        controller: username,
                        keyboardType: TextInputType.emailAddress,
                        validator: (value) =>
                          ValidationFunctions.validateRequired(value, 'name'), ),
                      
                      SizedBox(height: 30*k),
                      CustomBuildTextField(
                        title: "Password",
                        hint: "........",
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
                        validator: (value) =>
                            ValidationFunctions.validateMinLength(
                          value,
                          8,
                          'Password',
                        ),
                      ),
                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(
                          style: TextButton.styleFrom(
                            padding: EdgeInsets.zero,
                          ),
                          onPressed: () {},
                          child: Text(
                            "Recovery Password",
                            style: AppTextStyle.regular400Size12,
                          ),
                        ),
                      ),
                      SizedBox(height: 24*k),
                      CustomButton(
                        text: "Sign in",
                        isLoading: isLoading,
                        onTap: isLoading
                            ? null
                            : () {
                                if (formKey.currentState!.validate()) {
                                  login(
                                    username.text.trim(),
                                    password.text,
                                  );
                                }
                              },
                      ),
                      SizedBox(height: 24*k),
                      CustomSigninWithGoogle(
                        text: "Sign In with Google",
                      ),
                      const Spacer(),
                      CustomSignin(
                        title: "New User? ",
                        text: "Create Account",
                        onTap: (){
                          Navigator.pushNamed(context,"signUp" );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
