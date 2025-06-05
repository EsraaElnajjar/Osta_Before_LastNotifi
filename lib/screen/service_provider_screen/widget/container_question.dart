import 'package:osta_app/data/models/technicians/technicians_profile.dart';
import 'package:osta_app/data/setting/color_manager.dart';
import 'package:osta_app/data/setting/font_manager.dart';
import 'package:flutter/material.dart';

class ContainerQuestion extends StatefulWidget {
  const ContainerQuestion({super.key, this.technician});
  final TechnicianProfile? technician;

  @override
  State<ContainerQuestion> createState() => _ContainerQuestionState();
}

int _open = -1;

class _ContainerQuestionState extends State<ContainerQuestion> {
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      physics: NeverScrollableScrollPhysics(),
      padding: EdgeInsets.all(0),
      shrinkWrap: true,
      itemCount: widget.technician?.faqs?.length ?? 0,
      itemBuilder:
          (context, index) => InkWell(
            onTap:
                () => setState(() {
                  if (_open == index) {
                    _open = -1;
                  } else {
                    _open = index;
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
                        _open == index
                            ? BorderRadius.only(
                              topLeft: Radius.circular(8),
                              topRight: Radius.circular(8),
                            )
                            : BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        widget.technician?.faqs?[index].question ?? "",
                        style: FontManager.s12w400(),
                      ),
                      Icon(
                        _open == index
                            ? Icons.keyboard_arrow_up
                            : Icons.keyboard_arrow_down,
                        color: ColorManager.darkGrey2,
                      ),
                    ],
                  ),
                ),
                Visibility(
                  visible: _open == index,
                  maintainAnimation: true,
                  maintainState: true,
                  child: AnimatedOpacity(
                    duration: const Duration(milliseconds: 1000),
                    curve: Curves.bounceInOut,
                    opacity: _open == index ? 1 : 0,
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
                      child: Text(
                        widget.technician?.faqs?[index].answer ?? "",
                        style: FontManager.s11w500(),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
    );
  }
}
