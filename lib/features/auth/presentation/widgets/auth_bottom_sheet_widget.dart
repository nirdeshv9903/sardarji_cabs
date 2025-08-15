import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../common/common.dart';
import '../../../../core/utils/custom_button.dart';
import '../../../../core/utils/custom_loader.dart';
import '../../../../core/utils/custom_text.dart';
import '../../../../core/utils/custom_textfield.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../account/presentation/pages/settings/page/terms_privacy_policy_view_page.dart';

class AuthBottomSheetWidget extends StatefulWidget {
  final TextEditingController emailOrMobile;
  final dynamic continueFunc;
  final bool showLoginBtn;
  final bool isLoginByEmail;
  final Function()? onTapEvent;
  final Function(String)? onChangeEvent;
  final Function(String)? onSubmitEvent;
  final Function()? countrySelectFunc;
  final GlobalKey<FormState> formKey;
  final String dialCode;
  final String flagImage;
  final FocusNode focusNode;
  final bool isShowLoader;
  const AuthBottomSheetWidget({
    super.key,
    required this.emailOrMobile,
    required this.continueFunc,
    required this.showLoginBtn,
    required this.isLoginByEmail,
    this.onTapEvent,
    this.onChangeEvent,
    this.onSubmitEvent,
    required this.formKey,
    required this.dialCode,
    required this.flagImage,
    this.countrySelectFunc,
    required this.focusNode,
    required this.isShowLoader,
  });

  @override
  State<StatefulWidget> createState() => AuthBottomSheetWidgetState();
}

class AuthBottomSheetWidgetState extends State<AuthBottomSheetWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    scaleAnimation =
        CurvedAnimation(parent: _controller, curve: Curves.linearToEaseOut);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _continuePressed() {
    _controller.forward();
  }

  _closeDialog() {
    _controller.reverse();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Stack(
      children: <Widget>[
        Container(
          height: widget.showLoginBtn ? size.height * 0.42 : size.height * 0.28,
          decoration: BoxDecoration(
            color: AppColors.surface,
            boxShadow: [
              BoxShadow(
                color: AppColors.shadowColor,
                blurRadius: 20,
                spreadRadius: 0,
                offset: const Offset(0, -5),
              ),
            ],
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(30),
              topRight: Radius.circular(30),
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Enhanced welcome section with better styling
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: SvgPicture.asset(
                        AppImages.hi,
                        height: 24,
                        width: 30,
                        colorFilter: ColorFilter.mode(
                          AppColors.primary,
                          BlendMode.srcIn,
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: MyText(
                        text:
                            '${AppLocalizations.of(context)!.welcome}, ${AppLocalizations.of(context)!.user}',
                        textStyle:
                            Theme.of(context).textTheme.headlineSmall!.copyWith(
                                  fontSize: 24,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.textPrimary,
                                ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: size.width * 0.05),

                // Enhanced label with better typography
                MyText(
                  text:
                      '${AppLocalizations.of(context)!.email}/${AppLocalizations.of(context)!.mobile}',
                  textStyle: Theme.of(context).textTheme.titleMedium!.copyWith(
                        color: AppColors.textSecondary,
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                      ),
                ),
                SizedBox(height: size.width * 0.02),

                // Enhanced form field with better styling
                Form(
                  key: widget.formKey,
                  child: CustomTextField(
                    controller: widget.emailOrMobile,
                    filled: true,
                    focusNode: widget.focusNode,
                    hintText: AppLocalizations.of(context)!
                        .emailAddressOrMobileNumber,
                    prefixConstraints:
                        BoxConstraints(maxWidth: size.width * 0.25),
                    prefixIcon: !widget.isLoginByEmail
                        ? Container(
                            margin: const EdgeInsets.only(right: 8),
                            child: InkWell(
                              onTap: widget.countrySelectFunc,
                              borderRadius: BorderRadius.circular(8),
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 4),
                                decoration: BoxDecoration(
                                  color: AppColors.surfaceLight,
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(
                                    color: AppColors.borderColorLight,
                                    width: 1,
                                  ),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Container(
                                      height: 20,
                                      width: 25,
                                      margin: const EdgeInsets.only(right: 6),
                                      decoration: BoxDecoration(
                                        shape: BoxShape.rectangle,
                                        borderRadius: BorderRadius.circular(4),
                                      ),
                                      child: CachedNetworkImage(
                                        imageUrl: widget.flagImage,
                                        fit: BoxFit.fill,
                                        placeholder: (context, url) =>
                                            const Center(
                                          child: Loader(),
                                        ),
                                        errorWidget: (context, url, error) =>
                                            const Center(
                                          child: Text(""),
                                        ),
                                      ),
                                    ),
                                    MyText(
                                      text: widget.dialCode,
                                      textStyle: Theme.of(context)
                                          .textTheme
                                          .bodyMedium!
                                          .copyWith(
                                            fontWeight: FontWeight.w600,
                                            color: AppColors.textSecondary,
                                          ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          )
                        : null,
                    onTap: widget.onTapEvent,
                    onSubmitted: widget.onSubmitEvent,
                    onChange: widget.onChangeEvent,
                    validator: (value) {
                      if (value!.isNotEmpty &&
                          !AppValidation.emailValidate(value) &&
                          !AppValidation.mobileNumberValidate(value)) {
                        return AppLocalizations.of(context)!.validEmailMobile;
                      } else if (value.isEmpty) {
                        return AppLocalizations.of(context)!.enterEmailMobile;
                      } else {
                        return null;
                      }
                    },
                  ),
                ),

                SizedBox(height: size.width * 0.05),

                // Enhanced continue button with better styling
                Center(
                  child: Container(
                    width: size.width,
                    height: size.width * 0.12,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      gradient: (widget.emailOrMobile.text.isEmpty)
                          ? null
                          : LinearGradient(
                              colors: [
                                AppColors.gradientStart,
                                AppColors.gradientEnd,
                              ],
                              begin: Alignment.centerLeft,
                              end: Alignment.centerRight,
                            ),
                      color: (widget.emailOrMobile.text.isEmpty)
                          ? AppColors.greyLighter
                          : null,
                      boxShadow: (widget.emailOrMobile.text.isEmpty)
                          ? null
                          : [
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
                          if (widget.formKey.currentState!.validate() &&
                              widget.emailOrMobile.text.isNotEmpty) {
                            FocusScope.of(context).requestFocus(FocusNode());
                            _continuePressed();
                          }
                        },
                        child: Center(
                          child: MyText(
                            text: AppLocalizations.of(context)!.continueN,
                            textStyle: Theme.of(context)
                                .textTheme
                                .titleMedium!
                                .copyWith(
                                  color: (widget.emailOrMobile.text.isEmpty)
                                      ? AppColors.textMuted
                                      : AppColors.white,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 16,
                                ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

                SizedBox(height: size.width * 0.03),

                // Enhanced terms and privacy section with better styling
                Container(
                  width: size.width,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceLight,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: AppColors.borderColorLight,
                      width: 1,
                    ),
                  ),
                  child: Wrap(
                    alignment: WrapAlignment.center,
                    children: [
                      MyText(
                        text: '${AppLocalizations.of(context)!.byContinuing} ',
                        textStyle:
                            Theme.of(context).textTheme.bodyMedium!.copyWith(
                                  color: AppColors.textSecondary,
                                  fontWeight: FontWeight.normal,
                                ),
                      ),
                      InkWell(
                        onTap: () async {
                          Navigator.pushNamed(
                            context,
                            TermsPrivacyPolicyViewPage.routeName,
                            arguments: TermsAndPrivacyPolicyArguments(
                              isPrivacyPolicy: false,
                              url: AppConstants.termsCondition,
                            ),
                          );
                        },
                        child: MyText(
                          text: '${AppLocalizations.of(context)!.terms} ',
                          textStyle:
                              Theme.of(context).textTheme.bodyMedium!.copyWith(
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.textAccent,
                                    decoration: TextDecoration.underline,
                                  ),
                        ),
                      ),
                      MyText(
                        text: AppLocalizations.of(context)!.and,
                        textStyle:
                            Theme.of(context).textTheme.bodyMedium!.copyWith(
                                  color: AppColors.textSecondary,
                                  fontWeight: FontWeight.normal,
                                ),
                      ),
                      InkWell(
                        onTap: () async {
                          Navigator.pushNamed(
                            context,
                            TermsPrivacyPolicyViewPage.routeName,
                            arguments: TermsAndPrivacyPolicyArguments(
                              isPrivacyPolicy: true,
                              url: AppConstants.privacyPolicy,
                            ),
                          );
                        },
                        child: MyText(
                          text:
                              '${AppLocalizations.of(context)!.privacyPolicy} ',
                          textStyle:
                              Theme.of(context).textTheme.bodyMedium!.copyWith(
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.textAccent,
                                    decoration: TextDecoration.underline,
                                  ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),

        // Enhanced confirmation dialog with better styling
        AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            return Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: ScaleTransition(
                scale: scaleAnimation,
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.shadowColor,
                          blurRadius: 25,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 30, vertical: 20),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          // Enhanced phone number display
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 20, vertical: 16),
                            decoration: BoxDecoration(
                              color: AppColors.primary.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: AppColors.borderColorAccent
                                    .withOpacity(0.3),
                                width: 1,
                              ),
                            ),
                            child: Wrap(
                              alignment: WrapAlignment.center,
                              children: [
                                if (!widget.isLoginByEmail)
                                  MyText(
                                    text: widget.dialCode,
                                    textStyle: Theme.of(context)
                                        .textTheme
                                        .titleLarge!
                                        .copyWith(
                                          fontSize: 20,
                                          fontWeight: FontWeight.w600,
                                          color: AppColors.textAccent,
                                        ),
                                  ),
                                SizedBox(width: size.width * 0.02),
                                MyText(
                                  text: widget.emailOrMobile.text,
                                  maxLines: 3,
                                  textStyle: Theme.of(context)
                                      .textTheme
                                      .titleLarge!
                                      .copyWith(
                                        fontSize: 20,
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.textPrimary,
                                      ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 20),

                          // Enhanced confirmation text
                          RichText(
                            textAlign: TextAlign.center,
                            text: TextSpan(
                              children: [
                                TextSpan(
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium!
                                      .copyWith(
                                        color: AppColors.textSecondary,
                                      ),
                                  text:
                                      '${AppLocalizations.of(context)!.isThisCorrect} ',
                                ),
                                TextSpan(
                                  style: AppTextStyle.boldStyle(
                                    size: 16,
                                    weight: FontWeight.w600,
                                  ).copyWith(
                                    color: AppColors.textAccent,
                                    decoration: TextDecoration.underline,
                                    decorationStyle: TextDecorationStyle.solid,
                                  ),
                                  text: AppLocalizations.of(context)!.edit,
                                  recognizer: TapGestureRecognizer()
                                    ..onTap = _closeDialog,
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 20),

                          // Enhanced continue button
                          Container(
                            width: size.width,
                            height: size.width * 0.12,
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
                                onTap: widget.continueFunc,
                                child: Center(
                                  child: widget.isShowLoader
                                      ? SizedBox(
                                          height: size.width * 0.05,
                                          width: size.width * 0.05,
                                          child: const Loader(
                                            color: AppColors.white,
                                          ),
                                        )
                                      : MyText(
                                          text: AppLocalizations.of(context)!
                                              .continueN,
                                          textStyle: Theme.of(context)
                                              .textTheme
                                              .titleMedium!
                                              .copyWith(
                                                color: AppColors.white,
                                                fontWeight: FontWeight.w600,
                                                fontSize: 16,
                                              ),
                                        ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}
