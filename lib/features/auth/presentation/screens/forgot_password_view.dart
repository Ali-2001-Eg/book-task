import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/router/router.dart';
import '../../../../core/theme/theme.dart';
import '../../../../core/widgets/widgets.dart';
import '../widgets/custom_text_form_field.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../blocs/forgot_password/forgot_password_bloc.dart';
import '../../../../core/extensions/extensions.dart';
import '../../../../core/enum/snack_bar_enum.dart';

class ForgotPasswordView extends StatefulWidget {
  const ForgotPasswordView({super.key});

  @override
  State<ForgotPasswordView> createState() => _ForgotPasswordViewState();
}

class _ForgotPasswordViewState extends State<ForgotPasswordView> {
  final _emailController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _emailController.dispose();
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
                  text: 'Forgot Password',
                  style: AppTextTheme.headlineLarge.copyWith(
                    color: AppColors.color1,
                  ),
                ),
                const SizedBox(height: 8),
                Label(
                  text: 'Enter your email address to reset your password',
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
                const SizedBox(height: 40),
                const SizedBox(height: 40),
                BlocConsumer<ForgotPasswordBloc, ForgotPasswordState>(
                  listener: (context, state) {
                    if (state is ForgotPasswordSuccess) {
                      context.push(
                        Routes.forgotPasswordOtp,
                        extra: {
                          'email': _emailController.text,
                          'isForgotPassword': true,
                        },
                      );
                    } else if (state is ForgotPasswordFailure) {
                      context.showTopSnackBar(
                        message: state.failure.message,
                        type: SnackBarType.error,
                      );
                    }
                  },
                  builder: (context, state) {
                    return CustomElevatedButton.filled(
                      title: 'Send Code',
                      isLoading: state is ForgotPasswordLoading,
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          context.read<ForgotPasswordBloc>().add(
                            ForgotPasswordSubmitted(_emailController.text),
                          );
                        }
                      },
                      context: context,
                    );
                  },
                ),
                const SizedBox(height: 40),
                Center(
                  child: TextButton(
                    onPressed: () => context.pop(),
                    child: Label(
                      text: "Back to Login",
                      style: AppTextTheme.bodyMedium.copyWith(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
