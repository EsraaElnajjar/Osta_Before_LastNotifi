// import 'package:osta_app/data/setting/color_manager.dart';
// import 'package:flutter/material.dart';
//
// class RateStartWidget extends StatefulWidget {
//   const RateStartWidget({super.key, required Null Function(dynamic val) onRatingChanged});
//
//   @override
//   State<RateStartWidget> createState() => _RateStartWidgetState();
// }
//
// class _RateStartWidgetState extends State<RateStartWidget> {
//   int _rate = 0;
//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//       height: 50,
//       child: Padding(
//         padding: EdgeInsets.all(20),
//         child: ListView.builder(
//           padding: EdgeInsets.all(0),
//           physics: NeverScrollableScrollPhysics(),
//           itemCount: 5,
//           scrollDirection: Axis.horizontal,
//           itemBuilder:
//               (context, index) => IconButton(
//                 onPressed:
//                     () => setState(() {
//                       _rate = index;
//                     }),
//                 padding: EdgeInsets.all(5),
//                 icon: Icon(
//                   _rate - 1 > index ? Icons.star : Icons.star_outline,
//                   color: ColorManager.gold,
//                   size: 35,
//                 ),
//               ),
//         ),
//       ),
//     );
//   }
// }
import 'package:osta_app/data/setting/color_manager.dart';
import 'package:flutter/material.dart';

class RateStartWidget extends StatefulWidget {
  final String technicianName;
  final Function(int) onRatingChanged;

  const RateStartWidget({
    super.key,
    required this.onRatingChanged,
    required this.technicianName,
  });

  @override
  State<RateStartWidget> createState() => _RateStartWidgetState();
}

class _RateStartWidgetState extends State<RateStartWidget> {
  int _rate = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          'كيف كانت الخدمة مع ${widget.technicianName}؟',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        const SizedBox(height: 8),
        SizedBox(
          height: 80,
          child: Padding(
            padding: EdgeInsets.all(20),
            child: ListView.builder(
              padding: EdgeInsets.all(0),
              physics: NeverScrollableScrollPhysics(),
              itemCount: 5,
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) => IconButton(
                onPressed: () {
                  setState(() {
                    _rate = index + 1;
                  });
                  widget.onRatingChanged(_rate);
                },
                padding: EdgeInsets.all(5),
                icon: Icon(
                  _rate > index ? Icons.star : Icons.star_border,
                  color: ColorManager.gold,
                  size: 35,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
