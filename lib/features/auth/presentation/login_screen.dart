import 'package:flutter/material.dart';
import 'package:task10/core/const/constant_data.dart';
import 'package:task10/core/functions/shoeSnackBar.dart';
import 'package:task10/core/functions/validation_functions.dart';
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

  Future<void> login(String userName, String pass) async {
    setState(() => isLoading = true);
    try {
      await loginRepo.login(userName, pass);
      ConstantData.userToken =
          await SharedPreferencesService.getStringValue(PrefKey.token) ?? '';

     if ((ConstantData.userToken ?? '').isNotEmpty && mounted) {
        Navigator.pushReplacementNamed(context, 'home');
      } else if (mounted) {
        shoeSnackBar(
          context,
          'Login response did not contain an access token.',
        );
      }
    } on Exception catch (e) {
      if (mounted) shoeSnackBar(context, '$e');
    } finally {
      if (mounted) setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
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
                      horizontal: 24,
                      vertical: 22,
                    ),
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
                            title: 'Hello Again!',
                            subTitle:
                                'Fill your details or continue with social media',
                          ),
                          const SizedBox(height: 28),
                          CustomBuildTextField(
                            title: 'Username',
                            hint: 'Enter your username',
                            controller: username,
                            keyboardType: TextInputType.text,
                            validator: (value) =>
                                ValidationFunctions.validateRequired(
                              value,
                              'username',
                            ),
                          ),
                          const SizedBox(height: 20),
                          CustomBuildTextField(
                            title: 'Password',
                            hint: 'Enter your password',
                            controller: password,
                            keyboardType: TextInputType.text,
                            obscureText: isPasswordVisible,
                            suffixIcon: IconButton(
                              onPressed: () => setState(
                                () => isPasswordVisible = !isPasswordVisible,
                              ),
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
                                'Recovery Password',
                                style: AppTextStyle.regular400Size12.copyWith(
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 18),
                          CustomButton(
                            text: 'Sign in',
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
                          const SizedBox(height: 18),
                          const CustomSigninWithGoogle(
                            text: 'Sign In with Google',
                          ),
                          const SizedBox(height: 28),
                          CustomSignin(
                            title: 'New User? ',
                            text: 'Create Account',
                            onTap: () =>
                                Navigator.pushNamed(context, 'signUp'),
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
