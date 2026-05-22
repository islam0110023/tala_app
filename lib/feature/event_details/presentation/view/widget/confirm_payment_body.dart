import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:tala_app/core/utils/styling.dart';
import 'package:tala_app/core/widget/custom_button.dart';

class ConfirmPaymentBody extends StatelessWidget {
  const ConfirmPaymentBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const RSizedBox(height: 200, width: double.infinity),
        Container(
          padding: REdgeInsets.all(20),
          decoration: BoxDecoration(
            color: const Color(0xff3CA35F),
            borderRadius: BorderRadius.circular(180),
          ),
          child: Icon(Icons.done, color: Colors.white, size: 66.r),
        ),
        const RSizedBox(height: 40),
        Text(
          'Congratilations!',
          style: Styling.textStyle18.copyWith(color: const Color(0xFF530B6B)),
        ),
        const RSizedBox(height: 12),

        Text(
          'You have successfuly Booked Event Ticket.',
          style: Styling.textStyle13,
        ),
        const RSizedBox(height: 200),
        SizedBox(
          width: 300,
          child: CustomButton(
            onTap: () {
              context.pop();
            },
            name: 'Back to Home',
          ),
        ),
      ],
    );
  }
}
