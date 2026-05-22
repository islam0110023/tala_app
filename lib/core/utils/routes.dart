import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:tala_app/core/services/notification_service/push_notification_service.dart';
import 'package:tala_app/core/utils/service_locator.dart';
import 'package:tala_app/feature/auth/presentation/manager/get_user_complete_cubit/get_user_complete_cubit.dart';
import 'package:tala_app/feature/auth/presentation/manager/login_cubit/login_cubit.dart';
import 'package:tala_app/feature/auth/presentation/manager/register_cubit/register_cubit.dart';
import 'package:tala_app/feature/auth/presentation/manager/reset_password_cubit/reset_password_cubit.dart';
import 'package:tala_app/feature/auth/presentation/manager/save_user_auth_cubit/save_user_auth_cubit.dart';
import 'package:tala_app/feature/auth/presentation/view/complete_social_register_screen.dart';
import 'package:tala_app/feature/auth/presentation/view/forget_password_screen.dart';
import 'package:tala_app/feature/auth/presentation/view/login_screen.dart';
import 'package:tala_app/feature/auth/presentation/view/new_password_screen.dart';
import 'package:tala_app/feature/auth/presentation/view/otp_screen.dart';
import 'package:tala_app/feature/auth/presentation/view/register_screen.dart';
import 'package:tala_app/feature/chat/domain/entities/chats_entity.dart';
import 'package:tala_app/feature/chat/presentation/manager/apply_connection/apply_connection_cubit.dart';
import 'package:tala_app/feature/chat/presentation/manager/chats/chats_cubit.dart';
import 'package:tala_app/feature/chat/presentation/manager/check_connection/check_connection_cubit.dart';
import 'package:tala_app/feature/chat/presentation/manager/get_status/get_status_cubit.dart';
import 'package:tala_app/feature/chat/presentation/manager/get_typing/get_typing_cubit.dart';
import 'package:tala_app/feature/chat/presentation/manager/message_cubit/message_cubit.dart';
import 'package:tala_app/feature/chat/presentation/view/chat_screen.dart';
import 'package:tala_app/feature/chat/presentation/view/chat_view_images.dart';
import 'package:tala_app/feature/dating/presentation/manager/get_matches_user/get_matches_user_cubit.dart';
import 'package:tala_app/feature/dating/presentation/manager/get_user_vector/get_user_vector_cubit.dart';
import 'package:tala_app/feature/dating/presentation/manager/request_connection/request_connection_cubit.dart';
import 'package:tala_app/feature/event_details/presentation/manager/booking_event_cubit/booking_event_cubit.dart';
import 'package:tala_app/feature/event_details/presentation/manager/stripe_cubit/stripe_cubit.dart';
import 'package:tala_app/feature/event_details/presentation/view/confirm_payment.dart';
import 'package:tala_app/feature/event_details/presentation/view/event_details_screen.dart';
import 'package:tala_app/feature/home/presentation/manager/event_cubit/event_cubit.dart';
import 'package:tala_app/feature/home/presentation/manager/home_cubit/home_cubit.dart';
import 'package:tala_app/feature/home/presentation/view/home_screen.dart';
import 'package:tala_app/feature/notification/presentation/manager/notification/notification_cubit.dart';
import 'package:tala_app/feature/notification/presentation/view/notification_screen.dart';
import 'package:tala_app/feature/onboarding/presentation/view/onboarding_screen.dart';
import 'package:tala_app/feature/onboarding/presentation/view/onboarding_slide_screen.dart';
import 'package:tala_app/feature/onboarding/presentation/view/onboarding_tags_screen.dart';
import 'package:tala_app/feature/onboarding/presentation/view/onboarding_tala_screen.dart';
import 'package:tala_app/feature/profile/presentation/manager/open_ai_cubit/open_ai_cubit.dart';
import 'package:tala_app/feature/profile/presentation/manager/save_user_cubit/save_user_cubit.dart';
import 'package:tala_app/feature/profile/presentation/manager/store_vector_cubit/store_vector_cubit.dart';
import 'package:tala_app/feature/profile/presentation/manager/user_form_cubit/user_form_cubit.dart';
import 'package:tala_app/feature/profile/presentation/view/profile_like_1_screen.dart';
import 'package:tala_app/feature/profile/presentation/view/profile_like_2_screen.dart';
import 'package:tala_app/feature/profile/presentation/view/profile_music_preferences_screen.dart';
import 'package:tala_app/feature/profile/presentation/view/profile_select_passions_screen.dart';
import 'package:tala_app/feature/profile/presentation/view/profile_set_info_screen.dart';
import 'package:tala_app/feature/profile_home/presentation/manager/event_favorite/event_favorite_cubit.dart';
import 'package:tala_app/feature/profile_home/presentation/manager/privacy_policy/privacy_policy_cubit.dart';
import 'package:tala_app/feature/profile_home/presentation/manager/terms_conditions/terms_conditions_cubit.dart';
import 'package:tala_app/feature/profile_home/presentation/manager/update_profile/update_profile_cubit.dart';
import 'package:tala_app/feature/profile_home/presentation/view/favorite_event_screen.dart';
import 'package:tala_app/feature/profile_home/presentation/view/privacy_policy_screen.dart';
import 'package:tala_app/feature/profile_home/presentation/view/terms_conditions_screen.dart';
import 'package:tala_app/feature/profile_home/presentation/view/updata_profile_screen.dart';
import 'package:tala_app/feature/splash_screen/presentation/view/splash_screen.dart';
import 'package:tala_app/main.dart';

class AppRoutes {
  static const splashScreen = '/';
  static const onBoardingScreen = '/onboarding';
  static const loginScreen = '/login';
  static const registerScreen = '/register';
  static const profileSetInfoScreen = '/profile';
  static const newPasswordScreen = '/new_password';
  static const onBoardingSlideScreen = '/onboarding_slide';
  static const onBoardingTagsScreen = '/onboarding_tags';
  static const profileMusicPreferencesScreen =
      '/profile_music_preferences_screen';
  static const profileSelectPassionsScreen = '/profile_select_passion_screen';
  static const profileLike1Screen = '/profile_like_1_screen';
  static const profileLike2Screen = '/profile_like_2_screen';
  static const onBoardingTalaScreen = '/onboarding_tala_screen';
  static const otpScreen = '/otp_screen';
  static const chatScreen = '/chat_screen';
  static const forgetPasswordScreen = '/forget_password_screen';
  static const homeScreen = '/home_screen';
  static const notificationScreen = '/notification_screen';
  static const completeSocialRegisterScreen =
      '/complete_social_register_screen';
  static const chatViewImagesScreen = '/chat_view_images_screen';
  static const privacyPolicyScreen = '/privacy_policy_screen';
  static const termsConditionsScreen = '/terms_conditions_screen';
  static const updateProfileScreen = '/update_profile_screen';
  static final eventDetails = '/event_details';
  static final favoriteEventScreen = '/favorite_event_screen';
  static final confirmPayment = '/confirm_payment';

  static final route = GoRouter(
    navigatorKey: navigatorKey,
    initialLocation: splashScreen,
    routes: [
      GoRoute(
        path: splashScreen,
        builder: (context, state) => MultiBlocProvider(
          providers: [
            BlocProvider(create: (context) => GetUserCompleteCubit(getIt())),
          ],
          child: const SplashScreen(),
        ),
      ),
      GoRoute(
        path: onBoardingScreen,
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: loginScreen,
        builder: (context, state) => MultiBlocProvider(
          providers: [
            BlocProvider(create: (context) => LoginCubit(getIt(), getIt())),
            BlocProvider(create: (context) => GetUserCompleteCubit(getIt())),
            BlocProvider(create: (context) => UserFormCubit()),
          ],
          child: const LoginScreen(),
        ),
      ),
      GoRoute(
        path: registerScreen,
        builder: (context, state) => MultiBlocProvider(
          providers: [
            BlocProvider(create: (context) => RegisterCubit(getIt(), getIt())),
            BlocProvider(create: (context) => UserFormCubit()),
            BlocProvider(create: (context) => SaveUserAuthCubit(getIt())),
            BlocProvider(create: (context) => GetUserCompleteCubit(getIt())),
          ],
          child: const RegisterScreen(),
        ),
      ),
      GoRoute(
        path: profileSetInfoScreen,
        builder: (context, state) {
          final cubit = state.extra as UserFormCubit;
          return MultiBlocProvider(
            providers: [BlocProvider.value(value: cubit)],
            child: const ProfileSetInfoScreen(),
          );
        },
      ),
      GoRoute(
        path: newPasswordScreen,
        builder: (context, state) => const NewPasswordScreen(),
      ),
      GoRoute(
        path: onBoardingSlideScreen,
        builder: (context, state) => const OnboardingSlideScreen(),
      ),
      GoRoute(
        path: onBoardingTagsScreen,
        builder: (context, state) => const OnboardingTagsScreen(),
      ),
      GoRoute(
        path: profileMusicPreferencesScreen,
        builder: (context, state) {
          final cubit = state.extra as UserFormCubit;
          return MultiBlocProvider(
            providers: [BlocProvider.value(value: cubit)],
            child: const ProfileMusicPreferencesScreen(),
          );
        },
      ),
      GoRoute(
        path: profileSelectPassionsScreen,
        builder: (context, state) {
          final value = state.extra as UserFormCubit;
          return MultiBlocProvider(
            providers: [BlocProvider.value(value: value)],
            child: const ProfileSelectPassionsScreen(),
          );
        },
      ),
      GoRoute(
        path: profileLike1Screen,
        builder: (context, state) {
          final value = state.extra as UserFormCubit;
          return MultiBlocProvider(
            providers: [BlocProvider.value(value: value)],
            child: ProfileLike1Screen(),
          );
        },
      ),
      GoRoute(
        path: profileLike2Screen,
        builder: (context, state) {
          final value = state.extra as UserFormCubit;
          return MultiBlocProvider(
            providers: [
              BlocProvider.value(value: value),
              BlocProvider(create: (context) => SaveUserCubit(getIt())),
              BlocProvider(create: (context) => OpenAiCubit(getIt())),
              BlocProvider(create: (context) => StoreVectorCubit(getIt())),
            ],
            child: ProfileLike2Screen(),
          );
        },
      ),
      GoRoute(
        path: onBoardingTalaScreen,
        builder: (context, state) => const OnboardingTalaScreen(),
      ),
      GoRoute(
        path: forgetPasswordScreen,
        builder: (context, state) => BlocProvider(
          create: (context) => ResetPasswordCubit(getIt()),
          child: const ForgetPasswordScreen(),
        ),
      ),
      GoRoute(
        path: otpScreen,
        builder: (context, state) {
          final extra = state.extra as Map<String, dynamic>;
          final value = extra['cubit'] as UserFormCubit;
          return MultiBlocProvider(
            providers: [
              BlocProvider.value(value: value),
              BlocProvider(create: (context) => SaveUserAuthCubit(getIt())),
            ],
            child: const OtpScreen(),
          );
        },
      ),
      GoRoute(
        path: chatScreen,
        builder: (context, state) {
          final extra = state.extra as ChatEntity;
          PushNotificationsServices.pendingChatId = extra;

          return MultiBlocProvider(
            providers: [
              BlocProvider(create: (context) => CheckConnectionCubit(getIt())),
              BlocProvider(
                create: (context) => ApplyConnectionCubit(getIt(), getIt()),
              ),
              BlocProvider(
                create: (context) => MessageCubit(
                  getIt(),
                  getIt(),
                  getIt(),
                  getIt(),
                  getIt(),
                  getIt(),
                  getIt(),
                  getIt(),
                  getIt(),
                ),
              ),
              BlocProvider(create: (context) => GetTypingCubit(getIt())),
              BlocProvider(
                create: (context) =>
                    GetStatusCubit(getIt())..getChatStatus(extra.uid),
              ),
            ],
            child: const ChatScreen(),
          );
        },
      ),
      GoRoute(
        path: homeScreen,
        builder: (context, state) => MultiBlocProvider(
          providers: [
            BlocProvider(create: (context) => GetUserVectorCubit(getIt())),
            BlocProvider(create: (context) => GetMatchesUserCubit(getIt())),
            BlocProvider(create: (context) => RequestConnectionCubit(getIt())),
            BlocProvider(create: (context) => ChatsCubit(getIt())),
            BlocProvider(create: (context) => HomeCubit(getIt())),
            BlocProvider(create: (context) => EventCubit(getIt())),
          ],
          child: const HomeScreen(),
        ),
      ),
      GoRoute(
        path: notificationScreen,
        builder: (context, state) => BlocProvider(
          create: (context) => NotificationCubit(getIt(), getIt()),
          child: const NotificationScreen(),
        ),
      ),
      GoRoute(
        path: completeSocialRegisterScreen,
        builder: (context, state) => MultiBlocProvider(
          providers: [
            BlocProvider(create: (context) => UserFormCubit()),
            BlocProvider(create: (context) => SaveUserAuthCubit(getIt())),
          ],
          child: const CompleteSocialRegisterScreen(),
        ),
      ),
      GoRoute(
        path: chatViewImagesScreen,
        builder: (context, state) => const ChatViewImages(),
      ),
      GoRoute(
        path: privacyPolicyScreen,
        builder: (context, state) => BlocProvider(
          create: (context) => PrivacyPolicyCubit(getIt()),
          child: const PrivacyPolicyScreen(),
        ),
      ),
      GoRoute(
        path: termsConditionsScreen,
        builder: (context, state) => BlocProvider(
          create: (context) => TermsConditionsCubit(getIt()),
          child: const TermsConditionsScreen(),
        ),
      ),
      GoRoute(
        path: updateProfileScreen,
        builder: (context, state) => BlocProvider(
          create: (context) => UpdateProfileCubit(getIt()),
          child: const UpdateProfileScreen(),
        ),
      ),
      GoRoute(
        path: eventDetails,
        builder: (context, state) => MultiBlocProvider(
          providers: [
            BlocProvider(create: (context) => BookingEventCubit(getIt())),
            BlocProvider(create: (context) => StripeCubit(getIt())),
          ],
          child: const EventDetailsScreen(),
        ),
      ),
      GoRoute(
        path: favoriteEventScreen,
        builder: (context, state) => BlocProvider(
          create: (context) => EventFavoriteCubit(),
          child: const FavoriteEventScreen(),
        ),
      ),
      GoRoute(
        path: confirmPayment,
        builder: (context, state) => const ConfirmPayment(),
      ),
    ],
  );
}
