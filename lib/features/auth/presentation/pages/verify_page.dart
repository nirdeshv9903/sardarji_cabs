import 'dart:async';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import '../../../../common/common.dart';
import '../../../../core/utils/custom_background.dart';
import '../../../../core/utils/custom_button.dart';
import '../../../../core/utils/custom_loader.dart';
import '../../../../core/utils/custom_text.dart';
import '../../../../core/utils/custom_textfield.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../home/presentation/pages/home_page.dart';
import '../../../loading/application/loader_bloc.dart';
import '../../application/auth_bloc.dart';
import 'forgot_password_page.dart';
import 'register_page.dart';

class VerifyPage extends StatefulWidget {
  static const String routeName = '/verifyPage';
  final VerifyArguments arg;
  const VerifyPage({super.key, required this.arg});

  @override
  State<VerifyPage> createState() => _VerifyPageState();
}

class _VerifyPageState extends State<VerifyPage>
    with SingleTickerProviderStateMixin {
  Timer? timer;
  timerCount(BuildContext cont,
      {required int duration, bool? isCloseTimer}) async {
    int count = duration;

    if (isCloseTimer == null) {
      timer = Timer.periodic(const Duration(seconds: 1), (t) {
        count--;
        if (count <= 0) {
          timer?.cancel();
        }
        cont.read<AuthBloc>().add(VerifyTimerEvent(duration: count));
      });
    }

    if (isCloseTimer != null && isCloseTimer) {
      timer?.cancel();
      cont.read<AuthBloc>().add(VerifyTimerEvent(duration: 0));
    }
  }

  @override
  void dispose() {
    if (timer != null) {
      timer?.cancel();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AuthBloc()
        ..add(GetDirectionEvent())
        ..add(GetCommonModuleEvent()),
      child: BlocListener<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is AuthInitialState) {
            CustomLoader.loader(context);
          } else if (state is AuthDataLoadingState) {
            CustomLoader.loader(context);
          } else if (state is AuthDataSuccessState) {
            CustomLoader.dismiss(context);
            if (!widget.arg.userExist && widget.arg.isOtpVerify) {
              context.read<AuthBloc>().add(
                    SignInWithOTPEvent(
                      isOtpVerify: widget.arg.isOtpVerify,
                      isForgotPassword: false,
                      mobileOrEmail: widget.arg.mobileOrEmail,
                      dialCode: widget.arg.dialCode,
                      isLoginByEmail: widget.arg.isLoginByEmail,
                      context: context,
                    ),
                  );
              timerCount(context, duration: 60);
            }
          } else if (state is ForgotPasswordOTPSendState) {
            Navigator.pushNamed(
              context,
              ForgotPasswordPage.routeName,
              arguments: ForgotPasswordPageArguments(
                isLoginByEmail: widget.arg.isLoginByEmail,
                contryCode: widget.arg.dialCode,
                countryFlag: widget.arg.countryFlag,
                emailOrMobile: widget.arg.mobileOrEmail,
              ),
            );
          } else if (state is NewUserRegisterState) {
            Navigator.pushNamed(context, RegisterPage.routeName,
                arguments: RegisterPageArguments(
                  isLoginByEmail: widget.arg.isLoginByEmail,
                  dialCode: widget.arg.dialCode,
                  contryCode: widget.arg.countryCode,
                  countryFlag: widget.arg.countryFlag,
                  emailOrMobile: widget.arg.mobileOrEmail,
                  countryList: widget.arg.countryList,
                  isRefferalEarnings: widget.arg.isRefferalEarnings,
                ));
          } else if (state is LoginSuccessState ||
              state is ConfirmMobileOrEmailState) {
            context.read<LoaderBloc>().add(UpdateUserLocationEvent());
            Navigator.pushNamedAndRemoveUntil(
                context, HomePage.routeName, (route) => false);
          }
        },
        child: BlocBuilder<AuthBloc, AuthState>(
          builder: (context, state) {
            return GestureDetector(
              onTap: () {
                FocusScope.of(context).requestFocus(FocusNode());
              },
              child: Directionality(
                textDirection: context.read<AuthBloc>().textDirection == 'rtl'
                    ? TextDirection.rtl
                    : TextDirection.ltr,
                child: Scaffold(
                  resizeToAvoidBottomInset: true,
                  body: CustomBackground(
                    child: SafeArea(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Column(
                          children: [
                            SizedBox(
                                height:
                                    MediaQuery.of(context).size.width * 0.08),

                            // Enhanced header section with better styling
                            Container(
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: AppColors.surface.withOpacity(0.95),
                                borderRadius: BorderRadius.circular(20),
                                boxShadow: [
                                  BoxShadow(
                                    color: AppColors.shadowColor,
                                    blurRadius: 15,
                                    offset: const Offset(0, 5),
                                  ),
                                ],
                              ),
                              child: Column(
                                children: [
                                  // Enhanced content text
                                  context.read<AuthBloc>().isOtpVerify
                                      ? MyText(
                                          text: AppLocalizations.of(context)!
                                              .otpSendContent,
                                          textAlign: TextAlign.center,
                                          textStyle: Theme.of(context)
                                              .textTheme
                                              .bodyLarge!
                                              .copyWith(
                                                color: AppColors.textSecondary,
                                                fontWeight: FontWeight.w500,
                                                fontSize: 16,
                                              ),
                                        )
                                      : MyText(
                                          text: AppLocalizations.of(context)!
                                              .passwordContent,
                                          textAlign: TextAlign.center,
                                          textStyle: Theme.of(context)
                                              .textTheme
                                              .bodyLarge!
                                              .copyWith(
                                                color: AppColors.textSecondary,
                                                fontWeight: FontWeight.w500,
                                                fontSize: 16,
                                              ),
                                          maxLines: 2,
                                        ),
                                  const SizedBox(height: 20),

                                  // Enhanced phone number display
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 16, vertical: 12),
                                    decoration: BoxDecoration(
                                      color: AppColors.primary.withOpacity(0.1),
                                      borderRadius: BorderRadius.circular(16),
                                      border: Border.all(
                                        color: AppColors.borderColorAccent
                                            .withOpacity(0.3),
                                        width: 1,
                                      ),
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        if (!widget.arg.isLoginByEmail) ...[
                                          SizedBox(
                                            height: 24,
                                            width: 36,
                                            child: ClipRRect(
                                              borderRadius:
                                                  BorderRadius.circular(6),
                                              child: CachedNetworkImage(
                                                imageUrl:
                                                    widget.arg.countryFlag,
                                                fit: BoxFit.fill,
                                                placeholder: (context, url) =>
                                                    const Center(
                                                  child: Loader(),
                                                ),
                                                errorWidget:
                                                    (context, url, error) =>
                                                        const Center(
                                                  child: Text(""),
                                                ),
                                              ),
                                            ),
                                          ),
                                          const SizedBox(width: 12),
                                        ],
                                        Expanded(
                                          child: MyText(
                                            text: widget.arg.mobileOrEmail,
                                            textStyle: Theme.of(context)
                                                .textTheme
                                                .titleMedium!
                                                .copyWith(
                                                  color: AppColors.textPrimary,
                                                  fontWeight: FontWeight.w600,
                                                  fontSize: 18,
                                                ),
                                          ),
                                        ),
                                        const SizedBox(width: 12),
                                        InkWell(
                                          onTap: () {
                                            Navigator.pop(context);
                                          },
                                          borderRadius:
                                              BorderRadius.circular(20),
                                          child: Container(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 10, vertical: 6),
                                            decoration: BoxDecoration(
                                              color: AppColors.surfaceLight,
                                              borderRadius:
                                                  BorderRadius.circular(20),
                                              border: Border.all(
                                                color:
                                                    AppColors.borderColorLight,
                                                width: 1,
                                              ),
                                            ),
                                            child: MyText(
                                              text:
                                                  AppLocalizations.of(context)!
                                                      .change,
                                              textStyle: Theme.of(context)
                                                  .textTheme
                                                  .bodySmall!
                                                  .copyWith(
                                                    color: AppColors.textAccent,
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(height: 24),

                            // Enhanced form sections
                            if (widget.arg.userExist &&
                                !context.read<AuthBloc>().isOtpVerify)
                              passwordField(context),
                            if (!widget.arg.userExist ||
                                context.read<AuthBloc>().isOtpVerify)
                              buildPinField(context),

                            const SizedBox(height: 24),

                            buildLoginButton(context),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget passwordField(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surface.withOpacity(0.95),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadowColor,
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              MyText(
                text: AppLocalizations.of(context)!.password,
                textStyle: Theme.of(context).textTheme.titleMedium!.copyWith(
                      color: AppColors.textPrimary,
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
              ),
              InkWell(
                onTap: () {
                  context.read<AuthBloc>().isOtpVerify = true;
                  context.read<AuthBloc>().add(SignInWithOTPEvent(
                        isOtpVerify: true,
                        isForgotPassword: false,
                        dialCode: widget.arg.dialCode,
                        mobileOrEmail: widget.arg.mobileOrEmail,
                        isLoginByEmail: widget.arg.isLoginByEmail,
                        context: context,
                      ));

                  timerCount(context, duration: 60);
                },
                borderRadius: BorderRadius.circular(20),
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: AppColors.borderColorAccent.withOpacity(0.3),
                      width: 1,
                    ),
                  ),
                  child: MyText(
                    text: AppLocalizations.of(context)!.signInUsingOtp,
                    textStyle: Theme.of(context).textTheme.bodyMedium!.copyWith(
                          color: AppColors.textAccent,
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Enhanced password field
          CustomTextField(
            controller: context.read<AuthBloc>().passwordController,
            filled: true,
            obscureText: !context.read<AuthBloc>().showPassword,
            hintText: AppLocalizations.of(context)!.enterYourPassword,
            suffixIcon: InkWell(
              onTap: () {
                context.read<AuthBloc>().add(ShowPasswordIconEvent(
                    showPassword: context.read<AuthBloc>().showPassword));
              },
              borderRadius: BorderRadius.circular(20),
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.surfaceLight,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: !context.read<AuthBloc>().showPassword
                    ? Icon(
                        Icons.visibility_off_outlined,
                        color: AppColors.textSecondary,
                        size: 20,
                      )
                    : Icon(
                        Icons.visibility,
                        color: AppColors.textSecondary,
                        size: 20,
                      ),
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Enhanced forgot password link
          InkWell(
            onTap: () {
              context.read<AuthBloc>().add(
                    SignInWithOTPEvent(
                      isOtpVerify: true,
                      isForgotPassword: true,
                      mobileOrEmail: widget.arg.mobileOrEmail,
                      dialCode: widget.arg.dialCode,
                      isLoginByEmail: widget.arg.isLoginByEmail,
                      context: context,
                    ),
                  );
            },
            borderRadius: BorderRadius.circular(20),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.surfaceLight,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: AppColors.borderColorLight,
                  width: 1,
                ),
              ),
              child: MyText(
                text: '${AppLocalizations.of(context)!.forgetPassword} ?',
                textStyle: Theme.of(context).textTheme.bodyMedium!.copyWith(
                      color: AppColors.textAccent,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildPinField(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surface.withOpacity(0.95),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadowColor,
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              MyText(
                text: AppLocalizations.of(context)!.enterOtp,
                textStyle: Theme.of(context).textTheme.titleMedium!.copyWith(
                      color: AppColors.textPrimary,
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
              ),
              if (widget.arg.userExist &&
                  context.read<AuthBloc>().timerDuration == 0)
                InkWell(
                  onTap: () {
                    context.read<AuthBloc>().isOtpVerify = false;
                    timerCount(context, duration: 0, isCloseTimer: true);
                  },
                  borderRadius: BorderRadius.circular(20),
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceLight,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: AppColors.borderColorLight,
                        width: 1,
                      ),
                    ),
                    child: MyText(
                      text: AppLocalizations.of(context)!.signInUsingPass,
                      textStyle:
                          Theme.of(context).textTheme.bodySmall!.copyWith(
                                color: AppColors.textAccent,
                                fontWeight: FontWeight.w600,
                              ),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 16),

          // Enhanced OTP field with better styling
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.surfaceLight,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: AppColors.borderColorLight,
                width: 1,
              ),
            ),
            child: PinCodeTextField(
              appContext: context,
              controller: context.read<AuthBloc>().otpController,
              textStyle: Theme.of(context).textTheme.titleLarge!.copyWith(
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
              length: 6,
              obscureText: false,
              blinkWhenObscuring: false,
              animationType: AnimationType.fade,
              pinTheme: PinTheme(
                shape: PinCodeFieldShape.box,
                borderRadius: BorderRadius.circular(12),
                fieldHeight: 50,
                fieldWidth: 50,
                activeFillColor: AppColors.surface,
                inactiveFillColor: AppColors.surface,
                inactiveColor: AppColors.borderColorLight,
                selectedFillColor: AppColors.surface,
                selectedColor: AppColors.borderColorAccent,
                selectedBorderWidth: 2,
                inactiveBorderWidth: 1,
                activeBorderWidth: 2,
                activeColor: AppColors.borderColorAccent,
              ),
              cursorColor: AppColors.textAccent,
              animationDuration: const Duration(milliseconds: 300),
              enableActiveFill: true,
              enablePinAutofill: false,
              autoDisposeControllers: false,
              keyboardType: TextInputType.number,
              boxShadows: [
                BoxShadow(
                  offset: const Offset(0, 2),
                  color: AppColors.shadowColor,
                  blurRadius: 8,
                )
              ],
              beforeTextPaste: (_) => false,
              onChanged: (_) =>
                  context.read<AuthBloc>().add(OTPOnChangeEvent()),
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Enhanced resend OTP section
          Center(
            child: InkWell(
              onTap: context.read<AuthBloc>().timerDuration != 0
                  ? null
                  : () {
                      context.read<AuthBloc>().add(
                            SignInWithOTPEvent(
                              isOtpVerify: true,
                              isForgotPassword: false,
                              dialCode: widget.arg.dialCode,
                              mobileOrEmail: widget.arg.mobileOrEmail,
                              isLoginByEmail: widget.arg.isLoginByEmail,
                              context: context,
                            ),
                          );
                      timerCount(context, duration: 60);
                    },
              borderRadius: BorderRadius.circular(20),
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                decoration: BoxDecoration(
                  color: context.read<AuthBloc>().timerDuration != 0
                      ? AppColors.surfaceLight
                      : AppColors.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: context.read<AuthBloc>().timerDuration != 0
                        ? AppColors.borderColorLight
                        : AppColors.borderColorAccent.withOpacity(0.3),
                    width: 1,
                  ),
                ),
                child: MyText(
                  text: context.read<AuthBloc>().timerDuration != 0
                      ? '${AppLocalizations.of(context)!.resendOtp} 00:${context.read<AuthBloc>().timerDuration}'
                      : AppLocalizations.of(context)!.resendOtp,
                  textStyle: Theme.of(context).textTheme.bodyMedium!.copyWith(
                        color: context.read<AuthBloc>().timerDuration != 0
                            ? AppColors.textMuted
                            : AppColors.textAccent,
                        fontWeight: FontWeight.w600,
                      ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildLoginButton(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Container(
            width: double.infinity,
            height: MediaQuery.of(context).size.height * 0.065,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              gradient: LinearGradient(
                colors: [
                  AppColors.gradientStart,
                  AppColors.gradientEnd,
                ],
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withOpacity(0.3),
                  blurRadius: 15,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                borderRadius: BorderRadius.circular(20),
                onTap: () {
                  if (widget.arg.isOtpVerify ||
                      context.read<AuthBloc>().isOtpVerify) {
                    // OTPverify
                    context.read<AuthBloc>().add(
                          ConfirmOrVerifyOTPEvent(
                            isUserExist: widget.arg.userExist,
                            isLoginByEmail: widget.arg.isLoginByEmail,
                            isOtpVerify: context.read<AuthBloc>().isOtpVerify,
                            isForgotPasswordVerify: false,
                            mobileOrEmail: widget.arg.mobileOrEmail,
                            otp: context.read<AuthBloc>().otpController.text,
                            password: context
                                .read<AuthBloc>()
                                .passwordController
                                .text,
                            firebaseVerificationId:
                                context.read<AuthBloc>().firebaseVerificationId,
                            context: context,
                          ),
                        );
                  } else {
                    // PasswordLogin
                    context.read<AuthBloc>().add(LoginUserEvent(
                          emailOrMobile: widget.arg.mobileOrEmail,
                          otp: context.read<AuthBloc>().otpController.text,
                          password:
                              context.read<AuthBloc>().passwordController.text,
                          isOtpLogin: context.read<AuthBloc>().isOtpVerify,
                          isLoginByEmail: widget.arg.isLoginByEmail,
                          context: context,
                        ));
                  }
                },
                child: Center(
                  child: context.read<AuthBloc>().isLoading
                      ? SizedBox(
                          height: MediaQuery.of(context).size.width * 0.05,
                          width: MediaQuery.of(context).size.width * 0.05,
                          child: const Loader(
                            color: AppColors.white,
                          ),
                        )
                      : MyText(
                          text: (!widget.arg.userExist)
                              ? AppLocalizations.of(context)!.confirm
                              : AppLocalizations.of(context)!.login,
                          textStyle:
                              Theme.of(context).textTheme.titleMedium!.copyWith(
                                    color: AppColors.white,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 18,
                                  ),
                        ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
