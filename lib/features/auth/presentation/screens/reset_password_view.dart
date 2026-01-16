import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/router/router.dart';
import '../../../../core/theme/theme.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../../core/extensions/extensions.dart';
import '../../../../core/enum/snack_bar_enum.dart';
import '../blocs/reset_password/reset_password_bloc.dart';
import '../widgets/custom_text_form_field.dart';

class ResetPasswordView extends StatefulWidget {
  final String email;
  final String otp;

  const ResetPasswordView({super.key, required this.email, required this.otp});

  @override
  State<ResetPasswordView> createState() => _ResetPasswordViewState();
}

class _ResetPasswordViewState extends State<ResetPasswordView> {
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _passwordController.dispose();
    _confirmPasswordController.dispose();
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
                  text: 'Reset Password',
                  style: AppTextTheme.headlineLarge.copyWith(
                    color: AppColors.color1,
                  ),
                ),
                const SizedBox(height: 8),
                Label(
                  text: 'Enter your new password to secure your account',
                  style: AppTextTheme.bodyLarge.copyWith(color: Colors.grey),
                ),
                const SizedBox(height: 40),
                CustomTextFormField(
                  label: 'New Password',
                  hint: 'Enter new password',
                  controller: _passwordController,
                  isPassword: true,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter a password';
                    }
                    if (value.length < 6) {
                      return 'Password must be at least 6 characters';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),
                CustomTextFormField(
                  label: 'Confirm Password',
                  hint: 'Confirm your new password',
                  controller: _confirmPasswordController,
                  isPassword: true,
                  validator: (value) {
                    if (value != _passwordController.text) {
                      return 'Passwords do not match';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 40),
                BlocConsumer<ResetPasswordBloc, ResetPasswordState>(
                  listener: (context, state) {
                    if (state is ResetPasswordSuccess) {
                      context.showTopSnackBar(
                        message: 'Password reset successfully',
                      );
                      context.go(Routes.login);
                    } else if (state is ResetPasswordFailure) {
                      context.showTopSnackBar(
                        message: state.failure.message,
                        type: SnackBarType.error,
                      );
                    }
                  },
                  builder: (context, state) {
                    return CustomElevatedButton.filled(
                      title: 'Reset Password',
                      isLoading: state is ResetPasswordLoading,
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          context.read<ResetPasswordBloc>().add(
                            ResetPasswordSubmitted(
                              email: widget.email,
                              password: _passwordController.text,
                              otp: widget.otp,
                            ),
                          );
                        }
                      },
                      context: context,
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
