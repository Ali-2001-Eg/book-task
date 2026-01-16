part of 'router.dart';

abstract interface class AppRouter {
  static final GoRouter router = GoRouter(
    navigatorKey: navigatorKey,
    initialLocation: Routes.splash,
    routes: [
      GoRoute(
        path: Routes.splash,
        pageBuilder: (context, state) =>
            _buildPage(state: state, child: const SplashView()),
      ),
      GoRoute(
        path: Routes.onboarding,
        pageBuilder: (context, state) =>
            _buildPage(state: state, child: const OnboardingView()),
      ),
      GoRoute(
        path: Routes.login,
        pageBuilder: (context, state) =>
            _buildPage(state: state, child: const LoginView()),
      ),
      GoRoute(
        path: Routes.register,
        pageBuilder: (context, state) =>
            _buildPage(state: state, child: const RegisterView()),
      ),
      GoRoute(
        path: Routes.otp,
        pageBuilder: (context, state) {
          final extra = state.extra as Map<String, dynamic>;
          final email = extra['email'] as String;
          return _buildPage(
            state: state,
            child: BlocProvider(
              create: (context) => getIt<VerifyOTPBloc>(),
              child: OtpView(email: email),
            ),
          );
        },
      ),
      GoRoute(
        path: Routes.forgotPassword,
        pageBuilder: (context, state) => _buildPage(
          state: state,
          child: BlocProvider(
            create: (context) => getIt<ForgotPasswordBloc>(),
            child: const ForgotPasswordView(),
          ),
        ),
      ),
      GoRoute(
        path: Routes.forgotPasswordOtp,
        pageBuilder: (context, state) {
          final extra = state.extra as Map<String, dynamic>;
          final email = extra['email'] as String;
          return _buildPage(
            state: state,
            child: BlocProvider(
              create: (context) => getIt<VerifyOTPBloc>(),
              child: OtpView(email: email, isForgotPassword: true),
            ),
          );
        },
      ),
      GoRoute(
        path: Routes.resetPassword,
        pageBuilder: (context, state) {
          final extra = state.extra as Map<String, dynamic>;
          final email = extra['email'] as String;
          final otp = extra['otp'] as String;
          return _buildPage(
            state: state,
            child: BlocProvider(
              create: (context) => getIt<ResetPasswordBloc>(),
              child: ResetPasswordView(email: email, otp: otp),
            ),
          );
        },
      ),
      GoRoute(
        path: Routes.main,
        pageBuilder: (context, state) =>
            _buildPage(state: state, child: const MainView()),
      ),
      // Role-based Home Routes
      GoRoute(
        path: Routes.userHome,
        pageBuilder: (context, state) =>
            _buildPage(state: state, child: const UserHomeView()),
      ),
      GoRoute(
        path: Routes.adminHome,
        pageBuilder: (context, state) =>
            _buildPage(state: state, child: const AdminHomeView()),
      ),
      GoRoute(
        path: Routes.managerHome,
        pageBuilder: (context, state) =>
            _buildPage(state: state, child: const ManagerHomeView()),
      ),
      GoRoute(
        path: Routes.profile,
        pageBuilder: (context, state) =>
            _buildPage(state: state, child: const ProfileView()),
      ),
      GoRoute(
        path: Routes.usersList,
        pageBuilder: (context, state) =>
            _buildPage(state: state, child: const UsersListView()),
      ),
      GoRoute(
        path: Routes.reportsList,
        pageBuilder: (context, state) =>
            _buildPage(state: state, child: const ReportsListView()),
      ),
    ],
  );

  static Page _buildPage({
    required GoRouterState state,
    required Widget child,
  }) {
    return MaterialPage(
      key: state.pageKey,
      child: Stack(
        children: [
          child,
          Builder(
            builder: (context) {
              if (GoRouter.of(context).canPop()) {
                return Positioned(
                  top: MediaQuery.of(context).padding.top + 10,
                  left: 20,
                  child: IconButton(
                    icon: Icon(
                      Icons.arrow_back_ios_new,
                      color: AppColors.color1,
                    ),
                    onPressed: () => GoRouter.of(context).pop(),
                  ),
                );
              }
              return const SizedBox.shrink();
            },
          ),
        ],
      ),
    );
  }

  static Widget getRootApp({
    required BuildContext context,
    required GlobalKey<ScaffoldMessengerState> scaffoldMessengerKey,
  }) {
    return MaterialApp.router(
      scaffoldMessengerKey: scaffoldMessengerKey,
      routerConfig: router,
      title: 'Book',
      theme: AppThemeData.light(context),
      debugShowCheckedModeBanner: false,
      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: context.locale,
    );
  }
}
