import 'package:osta_app/data/local/languages/text_manager.dart';
import 'package:osta_app/screen/home_screen/widget/ads_widget.dart';
import 'package:osta_app/screen/home_screen/widget/category_tex_row.dart';
import 'package:osta_app/screen/home_screen/widget/category_widget.dart';
import 'package:osta_app/screen/home_screen/widget/more_botton.dart';
import 'package:osta_app/screen/home_screen/widget/service_provider_row.dart';
import 'package:osta_app/screen/home_screen/widget/text_row.dart';
import 'package:flutter/material.dart';

import 'custom_srvice_provider_row.dart';


class HomeBody extends StatelessWidget {
  const HomeBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          AdsWidget(type: 'important'),
          TextRowSize18(text: TextManager.categories),
          CategoryWidget(),
          MoreBotton(),
          TextRowSize18(text: TextManager.closeToYou),
          // CategoryTexRow(),
          // ServiceProviderRow(byRate: false, withFilter: true),
          CustomServiceProviderRow(),
          AdsWidget(type: 'normal'),
          TextRowSize18(text: TextManager.highestRated),
          ServiceProviderRow(byRate: true),
          SizedBox(height: 50),
        ],
      ),
    );
  }
}
