import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/local_storage/local_storage.dart';
import '../../../../core/router/router.dart';
import '../../../../core/service_locator/service_locator.dart';
import '../../../../core/theme/theme.dart';
import '../../../../core/widgets/widgets.dart';
import '../blocs/profile/profile_bloc.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<ProfileBloc>(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Profile'),
          centerTitle: true,
          backgroundColor: Colors.transparent,
          elevation: 0,
          automaticallyImplyLeading: false,
        ),
        body: SingleChildScrollView(
          child: BlocBuilder<ProfileBloc, ProfileState>(
            builder: (context, state) {
              if (state is ProfileLoading) {
                return SizedBox(
                    height: .8.sh,
                    child: const Center(child: CircularProgressIndicator()));
              } else if (state is ProfileLoaded) {
                final userData = state.userData;
                return SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        const SizedBox(height: 20),
                        CircleAvatar(
                          radius: 50,
                          backgroundColor:
                              AppColors.primary.withValues(alpha: 0.1),
                          child: Icon(
                            Icons.person,
                            size: 50,
                            color: AppColors.primary,
                          ),
                        ),
                        const SizedBox(height: 24),
                        Label(
                          text: userData.name ?? 'Unknown',
                          style: AppTextTheme.headlineMedium.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Label(
                          text: userData.email ?? 'No email',
                          style: AppTextTheme.bodyLarge
                              .copyWith(color: Colors.grey),
                        ),
                        const SizedBox(height: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: AppColors.primary.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Label(
                            text: (userData.role ?? 'user').toUpperCase(),
                            style: AppTextTheme.bodyMedium.copyWith(
                              color: AppColors.primary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        const SizedBox(height: 40),
                        _buildInfoRow('ID', userData.id?.toString() ?? 'N/A'),
                        _buildInfoRow('Email Verified',
                            userData.emailVerifiedAt != null ? 'Yes' : 'No'),
                        _buildInfoRow(
                            'Created At', _formatDate(userData.createdAt)),
                        const SizedBox(height: 40),
                        SizedBox(
                          width: double.infinity,
                          child: CustomElevatedButton.bordered(
                            title: 'Logout',
                            context: context,
                            textColor: Colors.red,
                            side: const BorderSide(color: Colors.red, width: 2),
                            onPressed: () async {
                              await getIt<IUserCache>().clearUserModel();
                              await getIt<ITokenCache>().clearAccessToken();
                              if (context.mounted) {
                                context.go(Routes.login);
                              }
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              } else if (state is ProfileError) {
                return SizedBox(
                  height: .8.sh,
                  child: Center(
                    child: Label(
                      maxLines: 4,
                      text: state.message,
                      style: AppTextTheme.headlineLarge
                          .copyWith(color: Colors.red),
                    ),
                  ),
                );
              }
              return const SizedBox.shrink();
            },
          ),
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Label(
            text: label,
            style: AppTextTheme.bodyMedium.copyWith(color: Colors.grey),
          ),
          Label(
            text: value,
            style:
                AppTextTheme.bodyMedium.copyWith(fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }

  String _formatDate(String? dateString) {
    if (dateString == null || dateString.isEmpty) return 'N/A';
    try {
      final date = DateTime.parse(dateString);
      return '${date.day}/${date.month}/${date.year}';
    } catch (_) {
      return dateString;
    }
  }
}
