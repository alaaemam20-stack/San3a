import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:san_aa/core/constants/app_assets.dart';
import 'package:san_aa/core/constants/app_colors.dart';
import 'package:san_aa/core/routes/app_router.dart';
import 'package:san_aa/core/widgets/app_back_header.dart';
import 'package:san_aa/core/widgets/app_state_views.dart';
import 'package:san_aa/core/widgets/custom_button.dart';
import 'package:san_aa/features/home/domain/entity/offer_entity.dart';
import 'package:san_aa/features/home/presentation/view_model/offers_cubit.dart';
import 'package:san_aa/features/home/presentation/view_model/offers_state.dart';

class OffersScreen extends StatelessWidget {
  const OffersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: SafeArea(
          child: Column(
            children: [
              const AppBackHeader(
                title: 'العروض والخصومات',
                subtitle: 'استفد بأحدث عروض وخصومات الحرفيين',
              ),
              Expanded(
                child: BlocBuilder<OffersCubit, OffersState>(
                  builder: (context, state) {
                    if (state is OffersLoading || state is OffersInitial) {
                      return const AppLoadingView();
                    }

                    if (state is OffersError) {
                      return AppErrorView(
                        message: state.message,
                        onRetry: () => context.read<OffersCubit>().loadOffers(),
                      );
                    }

                    final loaded = state as OffersLoaded;
                    if (loaded.offers.isEmpty) {
                      return const AppEmptyView(
                        title: 'لا توجد عروض متاحة حالياً',
                        subtitle: 'تابعنا قريباً لمتابعة أحدث الخصومات',
                        icon: Icons.local_offer_outlined,
                      );
                    }

                    return RefreshIndicator(
                      color: AppColors.maroon,
                      onRefresh: () => context.read<OffersCubit>().loadOffers(),
                      child: ListView.separated(
                        padding: EdgeInsets.fromLTRB(20.w, 8.h, 20.w, 24.h),
                        itemCount: loaded.offers.length,
                        separatorBuilder: (_, _) => SizedBox(height: 14.h),
                        itemBuilder: (context, index) {
                          return _OfferCard(offer: loaded.offers[index]);
                        },
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _OfferCard extends StatelessWidget {
  final OfferEntity offer;

  const _OfferCard({required this.offer});

  @override
  Widget build(BuildContext context) {
    final imagePath = offer.image.trim().isNotEmpty
        ? AppAssets.resolveServiceImage(offer.image)
        : AppAssets.homePromo;

    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(18.r),
        border: Border.all(color: AppColors.cardBorder),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            color: AppColors.maroon,
            padding: EdgeInsets.all(16.r),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (offer.discountPercent > 0)
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 10.w,
                            vertical: 4.h,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.goldAccent,
                            borderRadius: BorderRadius.circular(20.r),
                          ),
                          child: Text(
                            'خصم ${offer.discountPercent}%',
                            style: TextStyle(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.bold,
                              color: AppColors.maroon,
                            ),
                          ),
                        ),
                      SizedBox(height: 10.h),
                      Text(
                        offer.title,
                        style: TextStyle(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.bold,
                          color: AppColors.goldAccent,
                        ),
                      ),
                      SizedBox(height: 6.h),
                      Text(
                        offer.description,
                        style: TextStyle(
                          fontSize: 13.sp,
                          color: AppColors.white,
                          height: 1.45,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 12.w),
                ClipRRect(
                  borderRadius: BorderRadius.circular(14.r),
                  child: Image.asset(
                    imagePath,
                    width: 96.r,
                    height: 112.r,
                    fit: BoxFit.cover,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.all(14.r),
            child: CustomButton(
              text: offer.ctaLabel.isNotEmpty ? offer.ctaLabel : 'احجز دلوقتي',
              backgroundColor: AppColors.goldAccent,
              textColor: AppColors.maroon,
              onPressed: () {
                Navigator.pushNamed(context, AppRouter.craftsmen);
              },
            ),
          ),
        ],
      ),
    );
  }
}
