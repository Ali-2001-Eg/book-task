import 'package:book_task/core/enum/snack_bar_enum.dart';
import 'package:book_task/core/extensions/extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/router/router.dart';
import '../../../../core/theme/theme.dart';
import '../../../../core/widgets/widgets.dart';
import '../blocs/verify_otp/verify_otp_bloc.dart';

class OtpView extends StatefulWidget {
  final String email;
  final bool isForgotPassword;

  const OtpView({
    super.key,
    required this.email,
    this.isForgotPassword = false,
  });

  @override
  State<OtpView> createState() => _OtpViewState();
}

class _OtpViewState extends State<OtpView> {
  final List<TextEditingController> _controllers = List.generate(
    4,
    (index) => TextEditingController(),
  );

  @override
  void dispose() {
    for (var controller in _controllers) {
      controller.dispose();
    }
    super.dispose();
  }

  String get _otp => _controllers.map((e) => e.text).join();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 40),
              Label(
                text: 'Verify OTP',
                style: AppTextTheme.headlineLarge
                    .copyWith(color: AppColors.color1),
              ),
              const SizedBox(height: 8),
              Label(
                text: 'Enter the verification code sent to ${widget.email}',
                maxLines: 3,
                style: AppTextTheme.bodyMedium.copyWith(color: Colors.grey),
              ),
              const SizedBox(height: 60),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: List.generate(4, (index) => _buildOtpField(index)),
              ),
              const SizedBox(height: 60),
              BlocConsumer<VerifyOTPBloc, VerifyOTPState>(
                listener: (context, state) {
                  if (state is VerifyOTPSuccess) {
                    if (widget.isForgotPassword) {
                      context.pushReplacement(
                        Routes.resetPassword,
                        extra: {'email': widget.email, 'otp': _otp},
                      );
                    } else {
                      context.showTopSnackBar(
                        message: 'OTP verified successfully. Please login.',
                        type: SnackBarType.success,
                      );
                      context.go(Routes.login);
                    }
                  } else if (state is VerifyOTPFailure) {
                    context.showTopSnackBar(
                      message: state.failure.message,
                      type: SnackBarType.error,
                    );
                  }
                },
                builder: (context, state) {
                  return CustomElevatedButton.filled(
                    title: 'Verify',
                    isLoading: state is VerifyOTPLoading,
                    onPressed: () {
                      if (_otp.length == 4) {
                        context.read<VerifyOTPBloc>().add(
                              VerifyOTPSubmitted(widget.email, _otp),
                            );
                      } else {
                        context.showTopSnackBar(
                          message: 'Please enter a valid 4-digit OTP',
                          type: SnackBarType.warning,
                        );
                      }
                    },
                    context: context,
                  );
                },
              ),
              const SizedBox(height: 30),
              Center(
                child: TextButton(
                  onPressed: () {},
                  child: Label(
                    text: "Resend Code",
                    style: AppTextTheme.bodyMedium.copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOtpField(int index) {
    return Container(
      width: 60,
      height: 60,
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(12),
      ),
      child: TextField(
        controller: _controllers[index],
        textAlign: TextAlign.center,
        inputFormatters: [
          FilteringTextInputFormatter.digitsOnly,
        ],
        keyboardType: TextInputType.number,
        maxLength: 1,
        onChanged: (value) {
          if (value.isNotEmpty && index < 3) {
            FocusScope.of(context).nextFocus();
          } else if (value.isEmpty && index > 0) {
            FocusScope.of(context).previousFocus();
          }
        },
        decoration: InputDecoration(counterText: '', border: InputBorder.none),
      ),
    );
  }
}
