import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../common/common.dart';
import '../../../../core/utils/custom_text.dart';
import '../../../../l10n/app_localizations.dart';
import '../../application/home_bloc.dart';

class ServicesModuleWidget extends StatelessWidget {
  final BuildContext cont;

  const ServicesModuleWidget({super.key, required this.cont});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final homeBloc = context.read<HomeBloc>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Enhanced Service Title
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: AppColors.surfaceLight,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: AppColors.borderColorLight,
              width: 1,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  Icons.category,
                  color: AppColors.primary,
                  size: 20,
                ),
              ),
              SizedBox(width: size.width * 0.02),
              MyText(
                text: AppLocalizations.of(context)!.service,
                textStyle: Theme.of(context).textTheme.titleMedium!.copyWith(
                      color: AppColors.textPrimary,
                      fontWeight: FontWeight.w600,
                    ),
              ),
            ],
          ),
        ),

        SizedBox(height: size.width * 0.04),

        // Enhanced Service Cards
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              if (context.read<HomeBloc>().userData != null &&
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
                Padding(
                  padding: const EdgeInsets.only(right: 12),
                  child: InkWell(
                    onTap: () {
                      context
                          .read<HomeBloc>()
                          .add(ServiceTypeChangeEvent(serviceTypeIndex: 0));
                    },
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      height: size.width * 0.22,
                      width: size.width * 0.22,
                      decoration: BoxDecoration(
                        color: context.read<HomeBloc>().selectedServiceType == 0
                            ? AppColors.primary.withOpacity(0.1)
                            : AppColors.surface,
                        border: Border.all(
                          width:
                              context.read<HomeBloc>().selectedServiceType == 0
                                  ? 2
                                  : 1,
                          color:
                              context.read<HomeBloc>().selectedServiceType == 0
                                  ? AppColors.primary
                                  : AppColors.borderColorLight,
                        ),
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.shadowColor.withOpacity(0.1),
                            blurRadius: 10,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: context
                                          .read<HomeBloc>()
                                          .selectedServiceType ==
                                      0
                                  ? AppColors.primary.withOpacity(0.1)
                                  : AppColors.surfaceLight,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Image.asset(
                              context.read<HomeBloc>().serviceTypeImages[0],
                              height: size.width * 0.08,
                            ),
                          ),
                          SizedBox(height: size.width * 0.02),
                          MyText(
                            text: AppLocalizations.of(context)!.ride,
                            textStyle: Theme.of(context)
                                .textTheme
                                .bodyMedium!
                                .copyWith(
                                  color: context
                                              .read<HomeBloc>()
                                              .selectedServiceType ==
                                          0
                                      ? AppColors.primary
                                      : AppColors.textPrimary,
                                  fontWeight: FontWeight.w600,
                                ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              if (context.read<HomeBloc>().userData != null &&
                  (context
                              .read<HomeBloc>()
                              .userData!
                              .enableModulesForApplications ==
                          'delivery' ||
                      context
                              .read<HomeBloc>()
                              .userData!
                              .enableModulesForApplications ==
                          'both'))
                Padding(
                  padding: const EdgeInsets.only(right: 12),
                  child: InkWell(
                    onTap: () {
                      context
                          .read<HomeBloc>()
                          .add(ServiceTypeChangeEvent(serviceTypeIndex: 1));
                    },
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      height: size.width * 0.22,
                      width: size.width * 0.22,
                      decoration: BoxDecoration(
                        color: context.read<HomeBloc>().selectedServiceType == 1
                            ? AppColors.primary.withOpacity(0.1)
                            : AppColors.surface,
                        border: Border.all(
                          width:
                              context.read<HomeBloc>().selectedServiceType == 1
                                  ? 2
                                  : 1,
                          color:
                              context.read<HomeBloc>().selectedServiceType == 1
                                  ? AppColors.primary
                                  : AppColors.borderColorLight,
                        ),
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.shadowColor.withOpacity(0.1),
                            blurRadius: 10,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: context
                                          .read<HomeBloc>()
                                          .selectedServiceType ==
                                      1
                                  ? AppColors.primary.withOpacity(0.1)
                                  : AppColors.surfaceLight,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Image.asset(
                              context.read<HomeBloc>().serviceTypeImages[1],
                              height: size.width * 0.08,
                            ),
                          ),
                          SizedBox(height: size.width * 0.02),
                          MyText(
                            text: AppLocalizations.of(context)!.delivery,
                            textStyle: Theme.of(context)
                                .textTheme
                                .bodyMedium!
                                .copyWith(
                                  color: context
                                              .read<HomeBloc>()
                                              .selectedServiceType ==
                                          1
                                      ? AppColors.primary
                                      : AppColors.textPrimary,
                                  fontWeight: FontWeight.w600,
                                ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              if (homeBloc.userData != null &&
                  (homeBloc.userData!.showRentalRide ||
                      homeBloc.userData!.showTaxiRentalRide ||
                      homeBloc.userData!.showDeliveryRentalRide))
                Padding(
                  padding: const EdgeInsets.only(right: 12),
                  child: InkWell(
                    onTap: () {
                      context
                          .read<HomeBloc>()
                          .add(ServiceTypeChangeEvent(serviceTypeIndex: 2));
                    },
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      height: size.width * 0.22,
                      width: size.width * 0.22,
                      decoration: BoxDecoration(
                        color: context.read<HomeBloc>().selectedServiceType == 2
                            ? AppColors.primary.withOpacity(0.1)
                            : AppColors.surface,
                        border: Border.all(
                          width:
                              context.read<HomeBloc>().selectedServiceType == 2
                                  ? 2
                                  : 1,
                          color:
                              context.read<HomeBloc>().selectedServiceType == 2
                                  ? AppColors.primary
                                  : AppColors.borderColorLight,
                        ),
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.shadowColor.withOpacity(0.1),
                            blurRadius: 10,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: context
                                          .read<HomeBloc>()
                                          .selectedServiceType ==
                                      2
                                  ? AppColors.primary.withOpacity(0.1)
                                  : AppColors.surfaceLight,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Image.asset(
                              context.read<HomeBloc>().serviceTypeImages[2],
                              height: size.width * 0.08,
                            ),
                          ),
                          SizedBox(height: size.width * 0.02),
                          MyText(
                            text: AppLocalizations.of(context)!.rental,
                            textStyle: Theme.of(context)
                                .textTheme
                                .bodyMedium!
                                .copyWith(
                                  color: context
                                              .read<HomeBloc>()
                                              .selectedServiceType ==
                                          2
                                      ? AppColors.primary
                                      : AppColors.textPrimary,
                                  fontWeight: FontWeight.w600,
                                ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              if (context.read<HomeBloc>().userData != null &&
                  (context
                          .read<HomeBloc>()
                          .userData!
                          .showOutstationRideFeature ==
                      '1'))
                Padding(
                  padding: const EdgeInsets.only(right: 12),
                  child: InkWell(
                    onTap: () {
                      if (context
                          .read<HomeBloc>()
                          .pickupAddressList
                          .isNotEmpty) {
                        context
                            .read<HomeBloc>()
                            .add(ServiceTypeChangeEvent(serviceTypeIndex: 3));
                      }
                    },
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      height: size.width * 0.22,
                      width: size.width * 0.22,
                      decoration: BoxDecoration(
                        color: context.read<HomeBloc>().selectedServiceType == 3
                            ? AppColors.primary.withOpacity(0.1)
                            : AppColors.surface,
                        border: Border.all(
                          width:
                              context.read<HomeBloc>().selectedServiceType == 3
                                  ? 2
                                  : 1,
                          color:
                              context.read<HomeBloc>().selectedServiceType == 3
                                  ? AppColors.primary
                                  : AppColors.borderColorLight,
                        ),
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.shadowColor.withOpacity(0.1),
                            blurRadius: 10,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: context
                                          .read<HomeBloc>()
                                          .selectedServiceType ==
                                      3
                                  ? AppColors.primary.withOpacity(0.1)
                                  : AppColors.surfaceLight,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Image.asset(
                              context.read<HomeBloc>().serviceTypeImages[3],
                              height: size.width * 0.08,
                            ),
                          ),
                          SizedBox(height: size.width * 0.02),
                          MyText(
                            text: AppLocalizations.of(context)!.outStation,
                            textStyle: Theme.of(context)
                                .textTheme
                                .bodyMedium!
                                .copyWith(
                                  color: context
                                              .read<HomeBloc>()
                                              .selectedServiceType ==
                                          3
                                      ? AppColors.primary
                                      : AppColors.textPrimary,
                                  fontWeight: FontWeight.w600,
                                ),
                          ),
                        ],
                      ),
                    ),
                  ),
                )
            ],
          ),
        ),
      ],
    );
  }
}
