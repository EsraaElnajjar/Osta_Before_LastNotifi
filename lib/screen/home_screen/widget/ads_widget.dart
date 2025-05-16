import 'dart:async';

import 'package:osta_app/data/setting/color_manager.dart';
import 'package:osta_app/screen/home_screen/cubit/home_cubit.dart';
import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AdsWidget extends StatefulWidget {
  const AdsWidget({super.key});
  //final String imagePath;

  @override
  State<AdsWidget> createState() => _AdsWidgetState();
}

class _AdsWidgetState extends State<AdsWidget> {
  final PageController _pageController = PageController();
  // ignore: unused_field
  Timer? _timer;
  int _currentPage = 0;
  final int _numPages = 3;
  List<String> _imagePath = [];
  @override
  void initState() {
    _imagePath = BlocProvider.of<HomeCubit>(context).getAds();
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
      if (_currentPage < _numPages - 1) {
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
    return SizedBox(
      height: 150,
      child: PageView.builder(
        itemCount: _imagePath.length,
        controller: _pageController,
        itemBuilder: (context, index) {
          return Stack(
            children: [
              InkWell(
                onTap: () => BlocProvider.of<HomeCubit>(context).adsButton(),
                child: Container(
                  height: 150,
                  margin: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                  padding: EdgeInsets.all(0),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    image: DecorationImage(
                      fit: BoxFit.fill,
                      //صورة من api
                      image: AssetImage(_imagePath[index]),
                    ),
                  ),
                ),
              ),
              Positioned(
                bottom: 20,
                left: 0,
                right: 0,
                child: DotsIndicator(
                  dotsCount: _imagePath.length,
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
          );
        },
      ),
    );
  }
}
