import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:frankieuka/app/modules/client/artist_details/views/widgets/booking_date_time_picker.dart';
import 'package:frankieuka/app/modules/client/artist_details/views/widgets/payment_section.dart';
import 'package:frankieuka/app/modules/client/artist_details/views/widgets/service_at_home_section.dart';
import 'package:frankieuka/app/modules/client/artist_details/views/widgets/special_note.dart';
import 'package:frankieuka/app/modules/client/artist_details/views/widgets/total_service_price_card.dart';

import '../../../../../../core/utils/utils.dart';

class BookingForm extends StatelessWidget {
  const BookingForm({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme.bodyLarge;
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
          PaymentSection(),

          /// notes
         SpecialNote(),
          
          Utils.primaryButton(context: context,title: 'Continue',onTap: (){}),
          SizedBox(height: 8.h,)
          
        ],
      ),
    );
  }
}






