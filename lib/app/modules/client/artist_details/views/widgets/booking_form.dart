import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:frankieuka/app/modules/client/artist_details/views/widgets/booking_date_time_picker.dart';
import 'package:frankieuka/app/modules/client/artist_details/views/widgets/service_at_home_section.dart';
import 'package:frankieuka/app/modules/client/artist_details/views/widgets/special_note.dart';
import 'package:frankieuka/app/modules/client/artist_details/views/widgets/total_service_price_card.dart';

import 'package:get/get.dart';
import 'package:frankieuka/app/modules/client/artist_details/controllers/artist_details_controller.dart';
import '../../../../../../core/utils/utils.dart';

class BookingForm extends StatelessWidget {
  const BookingForm({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme.bodyLarge;
    final controller = Get.find<ArtistDetailsController>();

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        spacing: 16.h,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// all selected services and their prices
          TotalServicePriceCard(textTheme: textTheme),

          /// service type : service at home or client will visit the saloon/studio
          ServiceAtHomeSection(textTheme: textTheme),

          /// service booking date and time
          BookingDateTimePicker(),

          /// payment method
          // PaymentSection(),

          /// notes
          SpecialNote(),

          Obx(
            () => Utils.primaryButton(
              context: context,
              onTap: controller.isLoading.value
                  ? null
                  : () => controller.submitBooking(),
              title: controller.isLoading.value ? null : 'Book Now',
              child: controller.isLoading.value
                  ? SizedBox(
                      height: 20.r,
                      width: 20.r,
                      child: const CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 2,
                      ),
                    )
                  : null,
            ),
          ),
          SizedBox(height: 8.h),
        ],
      ),
    );
  }
}
