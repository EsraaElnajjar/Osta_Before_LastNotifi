import 'dart:async';

import 'package:osta_app/data/hostting/api.dart';
import 'package:osta_app/data/models/ads/ads.dart';
import 'package:osta_app/data/models/ads/ads_controller.dart';
import 'package:osta_app/data/setting/color_manager.dart';
import 'package:osta_app/screen/home_screen/cubit/home_cubit.dart';
import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

class AdsWidget extends StatefulWidget {
  const AdsWidget({super.key, required this.type});
  final String type;

  @override
  State<AdsWidget> createState() => _AdsWidgetState();
}

class _AdsWidgetState extends State<AdsWidget> {
  final PageController _pageController = PageController();
  // ignore: unused_field
  Timer? _timer;
  int _currentPage = 0;
  int? _numPages;
  //List<String> _imagePath = [];
  @override
  void initState() {
    //  _imagePath = BlocProvider.of<HomeCubit>(context).getAds();
    super.initState();
    _startAutoScroll();
  }

  @override
  void dispose() {
    super.dispose();
    _timer?.cancel();
    _pageController.dispose();
  }

  void _startAutoScroll() {
    _timer = Timer.periodic(const Duration(seconds: 3), (Timer timer) {
      if (_currentPage < (_numPages ?? 0) - 1) {
        _currentPage++;
      } else {
        _currentPage = 0;
      }

      _pageController.animateToPage(
        _currentPage,
        duration: const Duration(seconds: 1),
        curve: Curves.easeIn,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    int? count;
    return SizedBox(
      height: 150,
      child: FutureBuilder(
        future: AdsController().getAds(),
        builder:
            (context, snapshot) => PageView.builder(
              itemCount:
                  widget.type == 'all'
                      ? snapshot.data?.length
                      : snapshot.data
                          ?.where((element) => element.type == widget.type)
                          .toList()
                          .length,
              controller: _pageController,
              itemBuilder: (context, index) {
                List<Advertisement>? list;
                widget.type == 'all'
                    ? list = snapshot.data
                    : list =
                        snapshot.data
                            ?.where((element) => element.type == widget.type)
                            .toList();
                count = list?.length ?? 0;
                _numPages = list?.length ?? 0;
                return Skeletonizer(
                  enabled: snapshot.connectionState == ConnectionState.waiting,
                  child: Stack(
                    children: [
                      InkWell(
                        onTap:
                            () => BlocProvider.of<HomeCubit>(
                              context,
                            ).adsButton(list?[index].technicianId),
                        child: Container(
                          height: 150,
                          margin: EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 8,
                          ),
                          padding: EdgeInsets.all(0),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            image: DecorationImage(
                              fit: BoxFit.fill,
                              //صورة من api
                              image: NetworkImage(
                                Api.imagePath + (list?[index].image ?? ""),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 20,
                        left: 0,
                        right: 0,
                        child: DotsIndicator(
                          dotsCount: (count ?? 0) == 0 ? 1 : count ?? 1,
                          position: _currentPage.toDouble(),
                          decorator: DotsDecorator(
                            activeColor: ColorManager.primary,
                            size: const Size.square(9.0),
                            activeSize: const Size(18.0, 9.0),
                            activeShape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(5.0),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
      ),
    );
  }
}
