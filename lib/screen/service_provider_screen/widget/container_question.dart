import 'package:osta_app/data/setting/color_manager.dart';
import 'package:osta_app/data/setting/font_manager.dart';
import 'package:flutter/material.dart';

class ContainerQuestion extends StatefulWidget {
  const ContainerQuestion({
    super.key,
    required this.answer,
    required this.question,
  });
  final String question;
  final String answer;

  @override
  State<ContainerQuestion> createState() => _ContainerQuestionState();
}

int open = -1;

class _ContainerQuestionState extends State<ContainerQuestion> {
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      physics: NeverScrollableScrollPhysics(),
      padding: EdgeInsets.all(0),
      shrinkWrap: true,
      itemCount: 3,
      itemBuilder:
          (context, index) => InkWell(
            onTap:
                () => setState(() {
                  if (open == index) {
                    open = -1;
                  } else {
                    open = index;
                  }
                }),
            child: Column(
              children: [
                Container(
                  width: MediaQuery.sizeOf(context).width - 20,
                  margin: EdgeInsets.only(left: 20, right: 20, top: 5),
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  decoration: BoxDecoration(
                    color: ColorManager.lightGrey,
                    borderRadius:
                        open == index
                            ? BorderRadius.only(
                              topLeft: Radius.circular(8),
                              topRight: Radius.circular(8),
                            )
                            : BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(widget.question, style: FontManager.s12w400()),
                      Icon(
                        open == index
                            ? Icons.keyboard_arrow_up
                            : Icons.keyboard_arrow_down,
                        color: ColorManager.darkGrey2,
                      ),
                    ],
                  ),
                ),
                Visibility(
                  visible: open == index,
                  maintainAnimation: true,
                  maintainState: true,
                  child: AnimatedOpacity(
                    duration: const Duration(milliseconds: 1000),
                    curve: Curves.bounceInOut,
                    opacity: open == index ? 1 : 0,
                    child: Container(
                      width: MediaQuery.sizeOf(context).width - 20,
                      margin: EdgeInsets.only(left: 20, right: 20),
                      padding: EdgeInsets.symmetric(
                        horizontal: 25,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: ColorManager.white,
                        border: Border.all(color: ColorManager.lightGrey),
                        borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(8),
                          bottomRight: Radius.circular(8),
                        ),
                      ),
                      child: Text(widget.answer, style: FontManager.s11w500()),
                    ),
                  ),
                ),
              ],
            ),
          ),
    );
  }
}
