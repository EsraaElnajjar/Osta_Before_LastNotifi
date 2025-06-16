import 'package:osta_app/data/setting/image_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class LogoAnimate extends StatefulWidget {
  const LogoAnimate({super.key});

  @override
  State<LogoAnimate> createState() => _LogoAnimateState();
}

class _LogoAnimateState extends State<LogoAnimate>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: Duration(seconds: 1),
      vsync: this,
    );

    _animation = Tween<double>(begin: -1.0, end: 0.0).animate(_controller);

    _controller.forward();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: AnimatedBuilder(
        animation: _animation,
        builder: (context, child) {
          return Transform.translate(
            offset: Offset(
              MediaQuery.of(context).size.width * _animation.value,
              0,
            ),
            child: SvgPicture.asset(
              width: MediaQuery.sizeOf(context).width * 0.60,
              fit: BoxFit.fill,
              errorBuilder:
                  (context, error, stackTrace) =>
                      Center(child: Icon(Icons.error)),
              ImageManager.logo2,
            ),
          );
        },
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
