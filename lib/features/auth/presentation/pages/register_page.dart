import 'dart:io';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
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
import '../widgets/select_country_widget.dart';
import 'refferal_page.dart';

class RegisterPage extends StatelessWidget {
  static const String routeName = '/registerPage';
  final RegisterPageArguments arg;
  const RegisterPage({super.key, required this.arg});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return BlocProvider(
      create: (context) => AuthBloc()
        ..add(GetDirectionEvent())
        ..add(RegisterPageInitEvent(arg: arg)),
      child: BlocListener<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is AuthInitialState) {
            CustomLoader.loader(context);
          }
          if (state is AuthDataLoadingState) {
            CustomLoader.loader(context);
          }
          if (state is AuthDataSuccessState) {
            CustomLoader.dismiss(context);
          }
          if (state is LoginSuccessState) {
            context.read<LoaderBloc>().add(UpdateUserLocationEvent());
            if (arg.isRefferalEarnings == 1) {
              Navigator.pushNamedAndRemoveUntil(
                  context, RefferalPage.routeName, (route) => false);
            } else {
              Navigator.pushNamedAndRemoveUntil(
                  context, HomePage.routeName, (route) => false);
            }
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
                child: SafeArea(
                  child: Scaffold(
                    body: CustomBackground(
                      child: SafeArea(
                        child: SingleChildScrollView(
                          child: Padding(
                            padding: const EdgeInsets.all(20),
                            child: Form(
                              key: context.read<AuthBloc>().formKey,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // Enhanced header section
                                  Container(
                                    padding: const EdgeInsets.all(20),
                                    decoration: BoxDecoration(
                                      color:
                                          AppColors.surface.withOpacity(0.95),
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
                                        MyText(
                                          text: AppLocalizations.of(context)!
                                              .register,
                                          textStyle: Theme.of(context)
                                              .textTheme
                                              .headlineMedium!
                                              .copyWith(
                                                color: AppColors.textPrimary,
                                                fontWeight: FontWeight.w700,
                                                fontSize: 28,
                                              ),
                                        ),
                                        SizedBox(height: size.width * 0.06),
                                        buildProfilePick(size, context),
                                      ],
                                    ),
                                  ),

                                  SizedBox(height: size.width * 0.06),

                                  // Enhanced form section
                                  Container(
                                    padding: const EdgeInsets.all(20),
                                    decoration: BoxDecoration(
                                      color:
                                          AppColors.surface.withOpacity(0.95),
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
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        // Name field
                                        buildFormField(
                                          context,
                                          label: AppLocalizations.of(context)!
                                              .name,
                                          child: buildUserNameField(context),
                                        ),

                                        SizedBox(height: size.width * 0.04),

                                        // Mobile field
                                        buildFormField(
                                          context,
                                          label: AppLocalizations.of(context)!
                                              .mobile,
                                          child:
                                              buildMobileField(context, size),
                                        ),

                                        SizedBox(height: size.width * 0.04),

                                        // Email field
                                        buildFormField(
                                          context,
                                          label: AppLocalizations.of(context)!
                                              .email,
                                          child: buildEmailField(context),
                                        ),

                                        SizedBox(height: size.width * 0.04),

                                        // Gender field
                                        buildFormField(
                                          context,
                                          label: AppLocalizations.of(context)!
                                              .gender,
                                          child:
                                              buildDropDownGenderField(context),
                                        ),

                                        SizedBox(height: size.width * 0.04),

                                        // Password field
                                        buildFormField(
                                          context,
                                          label: AppLocalizations.of(context)!
                                              .password,
                                          child:
                                              buildPasswordField(context, size),
                                        ),
                                      ],
                                    ),
                                  ),

                                  SizedBox(height: size.width * 0.08),

                                  buildButton(context),

                                  SizedBox(height: size.width * 0.1),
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
          },
        ),
      ),
    );
  }

  Widget buildFormField(
    BuildContext context, {
    required String label,
    required Widget child,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        MyText(
          text: label,
          textStyle: Theme.of(context).textTheme.titleMedium!.copyWith(
                color: AppColors.textPrimary,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
        ),
        SizedBox(height: MediaQuery.of(context).size.width * 0.02),
        child,
      ],
    );
  }

  Widget buildProfilePick(Size size, BuildContext context) {
    return Center(
      child: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: AppColors.shadowColor,
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: CircleAvatar(
              radius: size.width * 0.15,
              backgroundColor: AppColors.surfaceLight,
              backgroundImage: context.read<AuthBloc>().profileImage.isNotEmpty
                  ? FileImage(File(context.read<AuthBloc>().profileImage))
                  : const AssetImage(AppImages.defaultProfile),
            ),
          ),
          Positioned(
            bottom: 0,
            right: 0,
            child: InkWell(
              onTap: () {
                _showImageSourceSheet(context);
              },
              borderRadius: BorderRadius.circular(25),
              child: Container(
                height: size.width * 0.12,
                width: size.width * 0.12,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.primary,
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primary.withOpacity(0.3),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: const Center(
                  child: Icon(
                    Icons.edit,
                    color: AppColors.white,
                    size: 20,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildButton(BuildContext context) {
    return Center(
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
              if (context.read<AuthBloc>().formKey.currentState!.validate() &&
                  !context.read<AuthBloc>().isLoading) {
                context.read<AuthBloc>().add(RegisterUserEvent(
                    userName: context.read<AuthBloc>().rUserNameController.text,
                    mobileNumber:
                        context.read<AuthBloc>().rMobileController.text,
                    emailAddress:
                        context.read<AuthBloc>().rEmailController.text,
                    password: context.read<AuthBloc>().rPasswordController.text,
                    countryCode: context.read<AuthBloc>().countryCode,
                    gender: context.read<AuthBloc>().selectedGender,
                    profileImage: context.read<AuthBloc>().profileImage,
                    context: context));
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
                      text: AppLocalizations.of(context)!.register,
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
  }

  Widget buildPasswordField(BuildContext context, Size size) {
    return CustomTextField(
      controller: context.read<AuthBloc>().rPasswordController,
      filled: true,
      obscureText: !context.read<AuthBloc>().showPassword,
      hintText: AppLocalizations.of(context)!.enterYourPassword,
      suffixConstraints: BoxConstraints(maxWidth: size.width * 0.2),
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
      validator: (value) {
        if (value!.isEmpty) {
          return AppLocalizations.of(context)!.enterPassword;
        } else if (value.length < 8) {
          return AppLocalizations.of(context)!.minPassRequired;
        } else {
          return null;
        }
      },
    );
  }

  Widget buildEmailField(BuildContext context) {
    return CustomTextField(
      controller: context.read<AuthBloc>().rEmailController,
      enabled: !context.read<AuthBloc>().isLoginByEmail,
      filled: true,
      fillColor: context.read<AuthBloc>().isLoginByEmail
          ? AppColors.surfaceLight
          : null,
      hintText:
          '${AppLocalizations.of(context)!.enterYourEmail} (${AppLocalizations.of(context)!.optional})',
      validator: (value) {
        if (value!.isNotEmpty && !AppValidation.emailValidate(value)) {
          return AppLocalizations.of(context)!.validEmail;
        } else {
          return null;
        }
      },
    );
  }

  Widget buildMobileField(BuildContext context, Size size) {
    return CustomTextField(
      controller: context.read<AuthBloc>().rMobileController,
      filled: true,
      fillColor: !context.read<AuthBloc>().isLoginByEmail
          ? AppColors.surfaceLight
          : null,
      enabled: context.read<AuthBloc>().isLoginByEmail,
      hintText: AppLocalizations.of(context)!.enterYourMobile,
      keyboardType: TextInputType.number,
      prefixConstraints: BoxConstraints(maxWidth: size.width * 0.25),
      prefixIcon: Container(
        margin: const EdgeInsets.only(right: 8),
        child: InkWell(
          onTap: () {
            showModalBottomSheet(
              isScrollControlled: true,
              enableDrag: true,
              context: context,
              builder: (cont) {
                return SelectCountryWidget(
                    countries: arg.countryList, cont: context);
              },
            );
          },
          borderRadius: BorderRadius.circular(8),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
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
                  child: (context.read<AuthBloc>().flagImage.isNotEmpty)
                      ? ClipRRect(
                          borderRadius: BorderRadius.circular(4),
                          child: CachedNetworkImage(
                            imageUrl: context.read<AuthBloc>().flagImage,
                            fit: BoxFit.fill,
                            placeholder: (context, url) => const Center(
                              child: Loader(),
                            ),
                            errorWidget: (context, url, error) => const Center(
                              child: Text(""),
                            ),
                          ),
                        )
                      : Container(
                          color: AppColors.greyLighter,
                          child: const Center(
                            child: Loader(),
                          ),
                        ),
                ),
                MyText(
                  text: context.read<AuthBloc>().dialCode,
                  textStyle: Theme.of(context).textTheme.bodyMedium!.copyWith(
                        fontWeight: FontWeight.w600,
                        color: AppColors.textSecondary,
                      ),
                ),
              ],
            ),
          ),
        ),
      ),
      validator: (value) {
        if (value!.isNotEmpty && !AppValidation.mobileNumberValidate(value)) {
          return AppLocalizations.of(context)!.validMobile;
        } else if (value.isEmpty) {
          return AppLocalizations.of(context)!.enterMobile;
        } else {
          return null;
        }
      },
    );
  }

  Widget buildUserNameField(BuildContext context) {
    return CustomTextField(
      controller: context.read<AuthBloc>().rUserNameController,
      filled: true,
      hintText: AppLocalizations.of(context)!.enterYourName,
      validator: (value) {
        if (value!.isEmpty) {
          return AppLocalizations.of(context)!.enterUserName;
        } else {
          return null;
        }
      },
    );
  }

  Widget buildDropDownGenderField(BuildContext context) {
    List<String> showGenderList = [
      AppLocalizations.of(context)!.male,
      AppLocalizations.of(context)!.female,
      AppLocalizations.of(context)!.preferNotSay,
    ];
    return DropdownButtonFormField(
      isExpanded: true,
      hint: Text(
        AppLocalizations.of(context)!.selectGender,
        style: Theme.of(context).textTheme.bodyMedium!.copyWith(
              color: AppColors.textMuted,
            ),
      ),
      style: Theme.of(context).textTheme.bodyMedium!.copyWith(
            color: AppColors.textPrimary,
          ),
      dropdownColor: AppColors.surface,
      icon: Icon(
        Icons.arrow_drop_down_circle,
        color: AppColors.textAccent,
      ),
      iconSize: 20,
      elevation: 10,
      onChanged: (newValue) {
        int index = showGenderList.indexOf(newValue.toString());
        if (index != -1) {
          String codedValue = context.read<AuthBloc>().genderList[index];
          context.read<AuthBloc>().selectedGender = codedValue;
        }
      },
      items: showGenderList.map<DropdownMenuItem>((value) {
        return DropdownMenuItem(
          value: value,
          alignment: AlignmentDirectional.centerStart,
          child: MyText(
            text: value,
            textStyle: Theme.of(context).textTheme.bodyMedium!.copyWith(
                  color: AppColors.textPrimary,
                ),
          ),
        );
      }).toList(),
      decoration: InputDecoration(
        isDense: true,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        hintText: '',
        hintStyle: Theme.of(context).textTheme.bodyMedium!.copyWith(
            fontSize: 16,
            fontWeight: FontWeight.w400,
            color: AppColors.textMuted),
        filled: true,
        fillColor: AppColors.surface,
        errorStyle: TextStyle(
          color: AppColors.error,
          fontWeight: FontWeight.w500,
          fontSize: 13,
        ),
        floatingLabelBehavior: FloatingLabelBehavior.auto,
        focusedErrorBorder: OutlineInputBorder(
          borderSide: BorderSide(color: AppColors.error, width: 2),
          borderRadius: BorderRadius.circular(12),
        ),
        errorBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: AppColors.error.withOpacity(0.6),
            width: 1,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: AppColors.borderColorAccent, width: 2),
          borderRadius: BorderRadius.circular(12),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: AppColors.borderColorLight,
            width: 1,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      autovalidateMode: AutovalidateMode.onUserInteraction,
      validator: (value) {
        if (context.read<AuthBloc>().selectedGender.isEmpty) {
          return AppLocalizations.of(context)!.requiredField;
        } else {
          return null;
        }
      },
    );
  }

  void _showImageSourceSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) => Container(
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(25),
            topRight: Radius.circular(25),
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.shadowColor,
              blurRadius: 20,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: AppColors.greyLighter,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              ListTile(
                leading: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    Icons.camera_alt,
                    size: 20,
                    color: AppColors.primary,
                  ),
                ),
                title: MyText(
                  text: AppLocalizations.of(context)!.cameraText,
                  textStyle: Theme.of(context).textTheme.titleMedium!.copyWith(
                        color: AppColors.textPrimary,
                        fontWeight: FontWeight.w600,
                      ),
                ),
                onTap: () {
                  Navigator.pop(context);
                  context
                      .read<AuthBloc>()
                      .add(ImageUpdateEvent(source: ImageSource.camera));
                },
              ),
              ListTile(
                leading: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    Icons.photo_library,
                    size: 20,
                    color: AppColors.primary,
                  ),
                ),
                title: MyText(
                  text: AppLocalizations.of(context)!.galleryText,
                  textStyle: Theme.of(context).textTheme.titleMedium!.copyWith(
                        color: AppColors.textPrimary,
                        fontWeight: FontWeight.w600,
                      ),
                ),
                onTap: () {
                  Navigator.pop(context);
                  context
                      .read<AuthBloc>()
                      .add(ImageUpdateEvent(source: ImageSource.gallery));
                },
              ),
              SizedBox(height: MediaQuery.of(context).padding.bottom),
            ],
          ),
        ),
      ),
    );
  }
}
