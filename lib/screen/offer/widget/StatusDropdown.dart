// // import 'package:flutter/cupertino.dart';
// // import 'package:flutter/material.dart';
// //
// // import '../../../data/hostting/api.dart';
// // import '../../../data/setting/color_manager.dart';
// //
// // // class StatusDropdown extends StatefulWidget {
// // //   final List<String> items;
// // //   final String initialValue;
// // //   final void Function(String) onChanged;
// // //
// // //   const StatusDropdown({
// // //     super.key,
// // //     required this.items,
// // //     required this.initialValue,
// // //     required this.onChanged,
// // //   });
// // //
// // //   @override
// // //   State<StatusDropdown> createState() => _StatusDropdownState();
// // // }
// // //
// // // class _StatusDropdownState extends State<StatusDropdown> {
// // //   late String selectedValue;
// // //   bool isExpanded = false;
// // //
// // //   @override
// // //   void initState() {
// // //     super.initState();
// // //     selectedValue = widget.initialValue;
// // //   }
// // //
// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return Column(
// // //       crossAxisAlignment: CrossAxisAlignment.start,
// // //       children: [
// // //         // الزر الأساسي
// // //         GestureDetector(
// // //           onTap: () {
// // //             setState(() {
// // //               isExpanded = !isExpanded;
// // //             });
// // //           },
// // //           child: Container(
// // //             // width: double.infinity,
// // //             width: 105,
// // //             padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
// // //             decoration: BoxDecoration(
// // //               color: ColorManager.gold,
// // //               borderRadius: BorderRadius.circular(4),
// // //             ),
// // //             child: Row(
// // //               //mainAxisAlignment: MainAxisAlignment.spaceBetween,
// // //               children: [
// // //
// // //                 Icon(
// // //                   isExpanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
// // //                   color: Colors.black,
// // //                 ),
// // //                 Text(
// // //                   selectedValue,
// // //                   style: TextStyle(
// // //                     color: Colors.black,
// // //                     fontWeight: FontWeight.bold,
// // //                     fontSize: 10,
// // //                   ),
// // //                 ),
// // //               ],
// // //             ),
// // //           ),
// // //         ),
// // //
// // //         // القائمة المنسدلة
// // //         if (isExpanded)
// // //           Container(
// // //             //width: double.infinity,
// // //             width: 105,
// // //             height: 37,
// // //             decoration: BoxDecoration(
// // //               color: Colors.white,
// // //               borderRadius: BorderRadius.vertical(
// // //                 bottom: Radius.circular(4),
// // //               ),
// // //               boxShadow: [
// // //                 BoxShadow(
// // //                   color: Colors.black12,
// // //                   blurRadius: 4,
// // //                   offset: Offset(0, 2),
// // //                 ),
// // //               ],
// // //             ),
// // //             child: Column(
// // //               children: widget.items
// // //                   .where((item) => item != selectedValue)
// // //                   .map(
// // //                     (item) => GestureDetector(
// // //                   onTap: () {
// // //                     setState(() {
// // //                       selectedValue = item;
// // //                       isExpanded = false;
// // //                     });
// // //                     widget.onChanged(item);
// // //                   },
// // //                   child: Container(
// // //                     width: double.infinity,
// // //                     padding: EdgeInsets.symmetric(vertical: 8),
// // //                     alignment: Alignment.center,
// // //                     child: Text(
// // //                       item,
// // //                       style: TextStyle(
// // //                         color: Colors.black,
// // //                         fontSize: 12,
// // //                       ),
// // //                       textAlign: TextAlign.center,
// // //                     ),
// // //                   ),
// // //                 ),
// // //               )
// // //                   .toList(),
// // //             ),
// // //
// // //           ),
// // //       ],
// // //     );
// // //   }
// // // }
// // import '../cubit/offer_cubit.dart';
// // class StatusDropdown extends StatefulWidget {
// //   final List<String> items;
// //   final String initialValue;
// //   final int orderId;
// //
// //   const StatusDropdown({
// //     super.key,
// //     required this.items,
// //     required this.initialValue,
// //     required this.orderId,
// //   });
// //
// //   @override
// //   State<StatusDropdown> createState() => _StatusDropdownState();
// // }
// //
// // class _StatusDropdownState extends State<StatusDropdown> {
// //   late String selectedValue;
// //   bool isCompleted = false;
// //
// //   @override
// //   void initState() {
// //     super.initState();
// //     // selectedValue = widget.initialValue;
// //     // if (selectedValue == "تمت الخدمة") {
// //     //   isCompleted = true;
// //     // }
// //     selectedValue = widget.initialValue;
// //     if (selectedValue == "completed") {
// //       isCompleted = true;
// //     }
// //   }
// //
// //   String getArabicStatus(String status) {
// //     switch (status) {
// //       case 'pending':
// //         return 'بانتظار الخدمة';
// //       case 'completed':
// //         return 'تمت الخدمة';
// //       default:
// //         return status;
// //     }
// //   }
// //
// //   Future<void> updateOrderStatus(BuildContext context, int orderId) async {
// //     try {
// //       final response = await Api.dioWithToken.post(
// //         Api.updateOrderStatus,
// //         // queryParameters: {"order_id": orderId},
// //         data: {"order_id": orderId},
// //
// //       );
// //
// //       if (response.statusCode == 200) {
// //         ScaffoldMessenger.of(context).showSnackBar(
// //           SnackBar(content: Text("تم تحديث حالة الطلب بنجاح")),
// //         );
// //       } else {
// //         ScaffoldMessenger.of(context).showSnackBar(
// //           SnackBar(content: Text("حدث خطأ أثناء التحديث")),
// //         );
// //       }
// //     } catch (e) {
// //       print("❌ Error updating status: $e");
// //       ScaffoldMessenger.of(context).showSnackBar(
// //         SnackBar(content: Text("فشل الاتصال بالسيرفر")),
// //       );
// //     }
// //   }
// //
// //
// //   void _handleStatusChange(String newValue) async {
// //     setState(() {
// //       selectedValue = newValue;
// //     });
// //
// //     if (newValue == "completed") {
// //       await updateOrderStatus(context, widget.orderId);
// //       setState(() {
// //         isCompleted = true;
// //       });
// //     }
// //   }
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     if (isCompleted) {
// //       return Container(
// //         padding: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
// //         decoration: BoxDecoration(
// //           color: ColorManager.primary,
// //           borderRadius: BorderRadius.circular(4),
// //         ),
// //         child: Text(
// //           "تمت الخدمة",
// //           style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12),
// //         ),
// //       );
// //     }
// //
// //     return DropdownButtonHideUnderline(
// //       // child: DropdownButton<String>(
// //       //   value: selectedValue,
// //       //   icon: Icon(Icons.arrow_drop_down),
// //       //   dropdownColor: Colors.white,
// //       //   style: TextStyle(color: Colors.black, fontSize: 12),
// //       //   onChanged: (String? newValue) {
// //       //     if (newValue != null) _handleStatusChange(newValue);
// //       //   },
// //       //   items: widget.items.map<DropdownMenuItem<String>>((String value) {
// //       //     return DropdownMenuItem<String>(
// //       //       value: value,
// //       //       child: Text(value),
// //       //     );
// //       //   }).toList(),
// //       // ),
// //         child: DropdownButton<String>(
// //           value: selectedValue,
// //           onChanged: (String? newValue) {
// //             if (newValue != null) _handleStatusChange(newValue);
// //           },
// //           items: widget.items.map((value) {
// //             return DropdownMenuItem<String>(
// //               value: value,
// //               child: Text(getArabicStatus(value)),
// //             );
// //           }).toList(),
// //         )
// //
// //     );
// //   }
// // }
// //
import 'package:flutter/material.dart';
import '../../../data/hostting/api.dart';
import '../../../data/setting/color_manager.dart';
//
// class StatusDropdown extends StatefulWidget {
//   final List<String> allStatuses; // فقط من السيرفر: مثلاً ["confirmed", "pending"]
//   final String initialValue;
//   final int orderId;
//
//   const StatusDropdown({
//     super.key,
//     required this.allStatuses,
//     required this.initialValue,
//     required this.orderId,
//   });
//
//   @override
//   State<StatusDropdown> createState() => _StatusDropdownState();
// }
//
// class _StatusDropdownState extends State<StatusDropdown> {
//   late String selectedValue;
//   bool isCompleted = false;
//
//   @override
//   void initState() {
//     super.initState();
//
//     // تحقق من صحة القيمة الابتدائية
//     if (widget.allStatuses.contains(widget.initialValue)) {
//       selectedValue = widget.initialValue;
//     } else {
//       selectedValue = widget.allStatuses.first;
//     }
//
//     if (selectedValue == "completed") {
//       isCompleted = true;
//     }
//   }
//
//   // ترجمة الحالات
//   String getArabicStatus(String status) {
//     switch (status) {
//       case 'pending':
//         return 'بانتظار الخدمة';
//       case 'confirmed':
//         return 'خدمة مؤكدة';
//       case 'completed':
//         return 'تمت الخدمة';
//       default:
//         return status;
//     }
//   }
//
//   // الاتصال بالسيرفر عند اكتمال الطلب
//   Future<void> updateOrderStatus(BuildContext context, int orderId,String status) async {
//     try {
//       final response = await Api.dioWithToken.post(
//         Api.updateOrderStatus,
//         data: {
//           "order_id": orderId,
//           "status": status,
//         },
//       );
//
//       if (response.statusCode == 200) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text("تم تحديث حالة الطلب بنجاح")),
//         );
//       } else {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text("حدث خطأ أثناء التحديث")),
//         );
//       }
//     } catch (e) {
//       print("❌ Error updating status: $e");
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text("فشل الاتصال بالسيرفر")),
//       );
//     }
//   }
//
//   // عند اختيار completed
//   void _handleStatusChange(String newValue) async {
//     setState(() {
//       selectedValue = newValue;
//     });
//
//     if (newValue == "completed") {
//       await updateOrderStatus(context, widget.orderId,'completed');
//       setState(() {
//         isCompleted = true;
//       });
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     if (isCompleted) {
//       return Container(
//         width: 105,
//         height: 30,
//         padding: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
//         decoration: BoxDecoration(
//           color: ColorManager.gold,
//           borderRadius: BorderRadius.circular(4),
//         ),
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             Text(
//               getArabicStatus("completed"),
//               style: TextStyle(
//                 color: Colors.black,
//                 fontWeight: FontWeight.bold,
//                 fontSize: 12,
//               ),
//             ),
//             Icon(Icons.done_all,size: 18,)
//           ],
//         ),
//       );
//     }
//
//
//     final dropdownItems = <String>{selectedValue, 'completed'}.toList();
//
//     // return DropdownButtonHideUnderline(
//     //   child: DropdownButton<String>(
//     //     value: dropdownItems.contains(selectedValue) ? selectedValue : null,
//     //     onChanged: (String? newValue) {
//     //       if (newValue != null && newValue != selectedValue) {
//     //         _handleStatusChange(newValue);
//     //       }
//     //     },
//     //     items: dropdownItems.map((value) {
//     //       return DropdownMenuItem<String>(
//     //         value: value,
//     //         child: Text(getArabicStatus(value)),
//     //       );
//     //     }).toList(),
//     //   ),
//     // );
//    return DropdownButtonHideUnderline(
//       child: Container(
//         width: 125,
//         height: 30,
//         decoration: BoxDecoration(
//           color: ColorManager.gold,
//           borderRadius: BorderRadius.circular(8),
//         ),
//         padding: EdgeInsets.symmetric(horizontal: 12),
//         child: DropdownButton<String>(
//           dropdownColor: Colors.white,
//           value: dropdownItems.contains(selectedValue) ? selectedValue : null,
//           icon: Icon(Icons.keyboard_arrow_down_rounded, color: Colors.black, size: 25),
//           iconEnabledColor: Colors.black,
//           isExpanded: true,
//           style: TextStyle(
//             color: Colors.black,
//             fontSize: 12,
//             fontFamily: 'Almarai',
//             fontWeight: FontWeight.bold,
//           ),
//           onChanged: (String? newValue) {
//             if (newValue != null && newValue != selectedValue) {
//               setState(() {
//                 selectedValue = newValue;
//               });
//               _handleStatusChange(newValue); // وظيفتك الأساسية هنا
//             }
//           },
//           items: dropdownItems.map((value) {
//             return DropdownMenuItem<String>(
//               value: value,
//               child: Text(getArabicStatus(value)),
//             );
//           }).toList(),
//         ),
//       ),
//     );
//   }
// }
//
class StatusDropdown extends StatefulWidget {
  final List<String> allStatuses;
  final String initialValue;
  final int orderId;

  const StatusDropdown({
    super.key,
    required this.allStatuses,
    required this.initialValue,
    required this.orderId,
  });

  @override
  State<StatusDropdown> createState() => _StatusDropdownState();
}

class _StatusDropdownState extends State<StatusDropdown> {
  late String selectedValue;
  bool isCompleted = false;
  bool isExpanded = false;

  @override
  void initState() {
    super.initState();
    selectedValue = widget.allStatuses.contains(widget.initialValue)
        ? widget.initialValue
        : widget.allStatuses.first;

    if (selectedValue == "completed") {
      isCompleted = true;
    }
  }

  String getArabicStatus(String status) {
    switch (status) {
      case 'pending':
        return 'بانتظار الخدمة';
      case 'confirmed':
        return 'خدمة مؤكدة';
      case 'completed':
        return 'تمت الخدمة';
      default:
        return status;
    }
  }

  Future<void> updateOrderStatus(BuildContext context, int orderId, String status) async {
    try {
      final response = await Api.dioWithToken.post(
        Api.updateOrderStatus,
        data: {
          "order_id": orderId,
          "status": status,
        },
      );

      if (response.statusCode == 200) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("تم تحديث حالة الطلب بنجاح")),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("حدث خطأ أثناء التحديث")),
        );
      }
    } catch (e) {
      print("❌ Error updating status: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("فشل الاتصال بالسيرفر")),
      );
    }
  }

  void _handleStatusChange(String newValue) async {
    setState(() {
      selectedValue = newValue;
      isExpanded = false;
    });

    if (newValue == "completed") {
      await updateOrderStatus(context, widget.orderId, 'completed');
      setState(() {
        isCompleted = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (isCompleted) {
      return Container(
        width: 105,
        height: 30,
        padding: EdgeInsets.symmetric(horizontal: 10),
        decoration: BoxDecoration(
          color: ColorManager.primary,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              getArabicStatus("completed"),
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
            Icon(Icons.done_all, size: 18, color: Colors.white),
          ],
        ),
      );
    }

    final dropdownItems = <String>{selectedValue, 'completed'}.toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: () {
            setState(() {
              isExpanded = !isExpanded;
            });
          },
          child: Container(
            width: 125,
            height: 30,
            padding: EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: ColorManager.gold,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  getArabicStatus(selectedValue),
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 12,
                    fontFamily: 'Almarai',
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Icon(
                  isExpanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                  color: Colors.black,
                  size: 22,
                ),
              ],
            ),
          ),
        ),
        if (isExpanded)
          Container(
            width: 125,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(8)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 4,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              children: dropdownItems
                  .where((item) => item != selectedValue)
                  .map(
                    (item) => GestureDetector(
                  onTap: () => _handleStatusChange(item),
                  child: Container(
                    padding: EdgeInsets.symmetric(vertical: 8),
                    alignment: Alignment.center,
                    child: Text(
                      getArabicStatus(item),
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ),
              )
                  .toList(),
            ),
          ),
      ],
    );
  }
}
