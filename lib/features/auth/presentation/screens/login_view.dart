import 'package:book_task/core/enum/snack_bar_enum.dart';
import 'package:book_task/core/extensions/extensions.dart';
import 'package:book_task/core/service_locator/service_locator.dart';
import 'package:book_task/features/auth/presentation/blocs/login/login_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/router/router.dart';
import '../../../../core/theme/theme.dart';
import '../../../../core/widgets/widgets.dart';
import '../widgets/custom_text_form_field.dart';
import '../widgets/social_login_buttons.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _formKey.currentState?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 40),
                Label(
                  text: 'Welcome Back!',
                  style: AppTextTheme.headlineLarge.copyWith(
                    color: AppColors.color1,
                  ),
                ),
                const SizedBox(height: 8),
                Label(
                  text: 'Login to your account to continue',
                  style: AppTextTheme.bodyLarge.copyWith(color: Colors.grey),
                ),
                const SizedBox(height: 40),
                CustomTextFormField(
                  label: 'Email Address',
                  hint: 'Enter your email',
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your email';
                    }
                    if (!RegExp(
                      r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                    ).hasMatch(value)) {
                      return 'Please enter a valid email';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),
                CustomTextFormField(
                  label: 'Password',
                  hint: 'Enter your password',
                  controller: _passwordController,
                  isPassword: true,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your password';
                    }
                    if (value.length < 6) {
                      return 'Password must be at least 6 characters';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () => context.push(Routes.forgotPassword),
                    child: Label(
                      text: 'Forgot Password?',
                      style: AppTextTheme.bodyMedium.copyWith(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                BlocProvider(
                  create: (context) => getIt<LoginBloc>(),
                  child: BlocConsumer<LoginBloc, LoginState>(
                    listener: (context, state) {
                      if (state is LoginSuccess) {
                        context.showTopSnackBar(
                          message: 'Login successful',
                          type: SnackBarType.success,
                        );
                        // Navigate based on user role
                        final role =
                            state.user.userData?.role?.toLowerCase() ?? 'user';
                        switch (role) {
                          case 'admin':
                            context.go(Routes.adminHome);
                            break;
                          case 'manager':
                            context.go(Routes.managerHome);
                            break;
                          default:
                            context.go(Routes.userHome);
                        }
                      } else if (state is LoginFailure) {
                        context.showTopSnackBar(
                          message: state.failure.message,
                          type: SnackBarType.error,
                        );
                      }
                    },
                    builder: (context, state) {
                      return Column(
                        children: [
                          CustomElevatedButton.filled(
                            title: 'Login',
                            context: context,
                            onPressed: () {
                              if (_formKey.currentState!.validate()) {
                                context.read<LoginBloc>().add(
                                      LoginSubmitted(
                                        _emailController.text,
                                        _passwordController.text,
                                      ),
                                    );
                              }
                            },
                            isLoading: state is LoginLoading,
                          ),
                          const SizedBox(height: 30),
                          SocialLoginButtons(
                            onGooglePressed: () {
                              context
                                  .read<LoginBloc>()
                                  .add(const GoogleLoginSubmitted());
                            },
                          ),
                        ],
                      );
                    },
                  ),
                ),
                const SizedBox(height: 30),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Label(
                      text: "Don't have an account? ",
                      style: AppTextTheme.bodyMedium,
                    ),
                    GestureDetector(
                      onTap: () => context.push(Routes.register),
                      child: Label(
                        text: 'Register',
                        style: AppTextTheme.bodyMedium.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
