import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../common/common.dart';
import '../../../../core/utils/custom_divider.dart';
import '../../../../core/utils/custom_navigation_icon.dart';
import '../../../../core/utils/custom_text.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../account/presentation/pages/account_page.dart';
import '../../application/home_bloc.dart';
import '../../domain/models/user_details_model.dart';
import 'banner_widget.dart';
import 'home_on_going_rides.dart';
import 'recent_search_places_widget.dart';
import 'services_module_widget.dart';

class BottomSheetWidget extends StatelessWidget {
  final BuildContext cont;

  const BottomSheetWidget({super.key, required this.cont});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return BlocProvider.value(
        value: cont.read<HomeBloc>(),
        child: BlocBuilder<HomeBloc, HomeState>(
          builder: (context, state) {
            return Container(
              height: size.height,
              margin: const EdgeInsets.only(top: 1),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(30),
                    topRight: Radius.circular(30)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (!context.read<HomeBloc>().isSheetAtTop) ...[
                    SizedBox(height: size.width * 0.04),
                    Center(
                        child: Container(
                      width: size.width * 0.15,
                      height: 4,
                      decoration: BoxDecoration(
                        color: AppColors.greyLighter,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    )),
                    SizedBox(height: size.width * 0.03),
                  ],
                  if (context.read<HomeBloc>().isSheetAtTop)
                    SizedBox(height: size.width * 0.15),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: BlocBuilder<HomeBloc, HomeState>(
                      builder: (context, state) {
                        final homeBloc = context.read<HomeBloc>();
                        if (homeBloc.userData == null) {
                          return const SizedBox
                              .shrink(); // Or a loading indicator
                        }
                        // Access the current sheetSize directly from HomeBloc
                        double sheetSize = context.read<HomeBloc>().sheetSize;
                        double maxSheetSize =
                            context.read<HomeBloc>().maxChildSize;
                        double recentSearchWidth = sheetSize == maxSheetSize
                            ? size.width * 0.9
                            : size.width * 0.9;
                        return Container(
                          width: size.width,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Padding(
                            padding: EdgeInsets.only(
                                right: size.width * 0.0,
                                left: size.width * 0,
                                top: size.width * 0.020,
                                bottom: size.width * 0.020),
                            child: Column(
                              children: [
                                Row(
                                  children: [
                                    SizedBox(width: size.width * 0.02),
                                    if (context.read<HomeBloc>().isSheetAtTop ==
                                            true &&
                                        context.read<HomeBloc>().userData !=
                                            null)
                                      Flexible(
                                        child: Container(
                                          decoration: BoxDecoration(
                                            color: AppColors.surfaceLight,
                                            borderRadius:
                                                BorderRadius.circular(16),
                                            boxShadow: [
                                              BoxShadow(
                                                color: AppColors.shadowColor,
                                                blurRadius: 10,
                                                offset: const Offset(0, 3),
                                              ),
                                            ],
                                          ),
                                          child: NavigationIconWidget(
                                            icon: InkWell(
                                              onTap: () {
                                                Navigator.pushNamed(context,
                                                        AccountPage.routeName,
                                                        arguments:
                                                            AccountPageArguments(
                                                                userData: context
                                                                    .read<
                                                                        HomeBloc>()
                                                                    .userData!))
                                                    .then((value) {
                                                  if (!context.mounted) return;
                                                  context
                                                      .read<HomeBloc>()
                                                      .add(GetDirectionEvent());
                                                  if (value != null) {
                                                    context
                                                            .read<HomeBloc>()
                                                            .userData =
                                                        value as UserDetail;
                                                    context
                                                        .read<HomeBloc>()
                                                        .add(UpdateEvent());
                                                  }
                                                });
                                              },
                                              borderRadius:
                                                  BorderRadius.circular(16),
                                              child: Container(
                                                padding:
                                                    const EdgeInsets.all(8),
                                                child: Icon(
                                                  Icons.menu,
                                                  size: 20,
                                                  color: AppColors.textAccent,
                                                ),
                                              ),
                                            ),
                                            isShadowWidget: false,
                                          ),
                                        ),
                                      ),
                                    if (context.read<HomeBloc>().isSheetAtTop)
                                      SizedBox(width: size.width * 0.02),
                                    Flexible(
                                      flex: context
                                          .read<HomeBloc>()
                                          .calculateResponsiveFlex(size.width),
                                      child: InkWell(
                                        onTap: () {
                                          final homeBloc =
                                              context.read<HomeBloc>();
                                          if (homeBloc.userData != null) {
                                            if (homeBloc.userData!
                                                        .enableModulesForApplications ==
                                                    'both' ||
                                                homeBloc.userData!
                                                        .enableModulesForApplications ==
                                                    'taxi') {
                                              homeBloc.add(
                                                  DestinationSelectEvent(
                                                      isPickupChange: false));
                                            } else {
                                              homeBloc.add(
                                                  ServiceTypeChangeEvent(
                                                      serviceTypeIndex: 1));
                                            }
                                          }
                                        },
                                        borderRadius: BorderRadius.circular(20),
                                        child: AnimatedContainer(
                                          transformAlignment:
                                              Alignment.centerRight,
                                          duration:
                                              const Duration(milliseconds: 100),
                                          width: recentSearchWidth,
                                          padding:
                                              EdgeInsets.all(size.width * 0.03),
                                          decoration: BoxDecoration(
                                            color: AppColors.surface,
                                            borderRadius:
                                                BorderRadius.circular(20),
                                            border: Border.all(
                                              color: AppColors.borderColorLight,
                                              width: 1,
                                            ),
                                            boxShadow: [
                                              BoxShadow(
                                                color: AppColors.shadowColor
                                                    .withOpacity(0.1),
                                                blurRadius: 15,
                                                offset: const Offset(0, 3),
                                                spreadRadius: 1,
                                              ),
                                            ],
                                          ),
                                          child: Row(
                                            children: [
                                              Container(
                                                width: size.width * 0.08,
                                                height: size.width * 0.08,
                                                decoration: BoxDecoration(
                                                  shape: BoxShape.circle,
                                                  color: AppColors.primary
                                                      .withOpacity(0.1),
                                                ),
                                                alignment: Alignment.center,
                                                child: Icon(
                                                  Icons.search,
                                                  size: 20,
                                                  color: AppColors.primary,
                                                ),
                                              ),
                                              SizedBox(
                                                  width: size.width * 0.03),
                                              Expanded(
                                                child: MyText(
                                                  text: AppLocalizations.of(
                                                          context)!
                                                      .whereAreYouGoing,
                                                  textStyle: Theme.of(context)
                                                      .textTheme
                                                      .bodyMedium!
                                                      .copyWith(
                                                          color: AppColors
                                                              .textSecondary,
                                                          fontSize: 16,
                                                          fontWeight:
                                                              FontWeight.w500),
                                                ),
                                              ),
                                              if (context
                                                          .read<HomeBloc>()
                                                          .userData !=
                                                      null &&
                                                  (context
                                                          .read<HomeBloc>()
                                                          .userData!
                                                          .showRideWithoutDestination ==
                                                      "1") &&
                                                  (context
                                                              .read<HomeBloc>()
                                                              .userData!
                                                              .enableModulesForApplications ==
                                                          'taxi' ||
                                                      context
                                                              .read<HomeBloc>()
                                                              .userData!
                                                              .enableModulesForApplications ==
                                                          'both'))
                                                InkWell(
                                                  onTap: () {
                                                    final homeBloc = context
                                                        .read<HomeBloc>();
                                                    if (homeBloc.userData !=
                                                        null) {
                                                      homeBloc.add(
                                                          RideWithoutDestinationEvent());
                                                    }
                                                  },
                                                  borderRadius:
                                                      BorderRadius.circular(16),
                                                  child: Container(
                                                    padding: const EdgeInsets
                                                        .symmetric(
                                                        horizontal: 12,
                                                        vertical: 6),
                                                    decoration: BoxDecoration(
                                                      color: AppColors
                                                          .surfaceLight,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              16),
                                                      border: Border.all(
                                                        color: AppColors
                                                            .borderColorLight,
                                                        width: 1,
                                                      ),
                                                    ),
                                                    child: MyText(
                                                      text: AppLocalizations.of(
                                                              context)!
                                                          .skip,
                                                      textStyle:
                                                          Theme.of(context)
                                                              .textTheme
                                                              .bodyMedium!
                                                              .copyWith(
                                                                color: AppColors
                                                                    .textAccent,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                              ),
                                                    ),
                                                  ),
                                                ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),

                                // Banner
                                if (context.read<HomeBloc>().isSheetAtTop ==
                                        false &&
                                    context.read<HomeBloc>().userData != null &&
                                    homeBloc.userData!.bannerImage != null &&
                                    context
                                        .read<HomeBloc>()
                                        .userData!
                                        .bannerImage
                                        .data
                                        .isNotEmpty) ...[
                                  SizedBox(height: size.width * 0.04),
                                  BannerWidget(cont: context),
                                ],

                                // Service Modules
                                if (context.read<HomeBloc>().userData != null &&
                                    ((context
                                                .read<HomeBloc>()
                                                .userData!
                                                .enableModulesForApplications ==
                                            'both') ||
                                        (context
                                                    .read<HomeBloc>()
                                                    .userData!
                                                    .enableModulesForApplications ==
                                                'taxi' &&
                                            context
                                                .read<HomeBloc>()
                                                .userData!
                                                .showRentalRide) ||
                                        (context
                                                    .read<HomeBloc>()
                                                    .userData!
                                                    .enableModulesForApplications ==
                                                'delivery' &&
                                            context
                                                .read<HomeBloc>()
                                                .userData!
                                                .showRentalRide)))
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 5),
                                    child: ServicesModuleWidget(cont: cont),
                                  ),

                                // ON GOING RIDES
                                if (context
                                    .read<HomeBloc>()
                                    .isMultipleRide) ...[
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 16, vertical: 8),
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 16, vertical: 12),
                                      decoration: BoxDecoration(
                                        color: AppColors.surfaceLight,
                                        borderRadius: BorderRadius.circular(16),
                                        border: Border.all(
                                          color: AppColors.borderColorLight,
                                          width: 1,
                                        ),
                                      ),
                                      child: Row(
                                        children: [
                                          Container(
                                            padding: const EdgeInsets.all(8),
                                            decoration: BoxDecoration(
                                              color: AppColors.primary
                                                  .withOpacity(0.1),
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                            ),
                                            child: Icon(
                                              Icons.directions_car,
                                              color: AppColors.primary,
                                              size: 20,
                                            ),
                                          ),
                                          SizedBox(width: size.width * 0.03),
                                          Expanded(
                                            child: MyText(
                                                text: AppLocalizations.of(
                                                        context)!
                                                    .onGoingRides,
                                                textStyle: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium!
                                                    .copyWith(
                                                        fontWeight:
                                                            FontWeight.w600,
                                                        color: AppColors
                                                            .textPrimary)),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: size.width * 0.02),
                                  HomeOnGoingRidesWidget(cont: context),
                                ],

                                // Recent search places
                                if (context
                                    .read<HomeBloc>()
                                    .recentSearchPlaces
                                    .isNotEmpty) ...[
                                  SizedBox(
                                      height: context
                                                  .read<HomeBloc>()
                                                  .isSheetAtTop ==
                                              false
                                          ? size.width * 0.02
                                          : size.width * 0.03),
                                  RecentSearchPlacesWidget(cont: context)
                                ],
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  SizedBox(height: size.width * 0.02),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (context.read<HomeBloc>().isSheetAtTop == true &&
                          context.read<HomeBloc>().userData != null &&
                          context.read<HomeBloc>().userData!.bannerImage !=
                              null &&
                          context
                              .read<HomeBloc>()
                              .userData!
                              .bannerImage
                              .data
                              .isNotEmpty) ...[
                        SizedBox(height: size.width * 0.04),
                        BannerWidget(cont: context),
                      ],
                    ],
                  ),
                  SizedBox(height: size.width * 0.1),
                  Expanded(
                      child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      image: const DecorationImage(
                        image: AssetImage(AppImages.bottomBackground),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ))
                ],
              ),
            );
          },
        ));
  }
}
