import 'package:osta_app/data/setting/color_manager.dart';
import 'package:osta_app/data/setting/font_manager.dart';
import 'package:osta_app/data/local/languages/text_manager.dart';
import 'package:osta_app/screen/offer/cubit/offer_cubit.dart';
import 'package:osta_app/screen/offer/widget/radio_filter_botton.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OptionFilter extends StatelessWidget {
  const OptionFilter({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OfferCubit, OfferState>(
      builder: (context, state) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            RadioFilterBotton(text: TextManager.highestRating, value: 1),
            RadioFilterBotton(text: TextManager.newestToOldest, value: 2),
            SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed:
                        () => BlocProvider.of<OfferCubit>(context).doneFilter(),
                    child: Text(
                      TextManager.done,
                      style: FontManager.s12w700(color: ColorManager.white),
                    ),
                  ),
                ),
              ],
            ),
          ],
        );
      },
    );
  }
}
