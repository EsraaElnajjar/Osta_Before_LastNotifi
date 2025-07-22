import 'package:osta_app/data/models/order/order.dart';
import 'package:osta_app/screen/filter_screen/widget/body_filter_screen.dart';
import 'package:osta_app/screen/filter_screen/widget/filter_appbar.dart';
import 'package:osta_app/screen/widget/screen_app.dart';
import 'package:flutter/material.dart';

class FilterScreen extends StatelessWidget {
  const FilterScreen({
    super.key,
    required this.category,
    this.subCategory,
    required this.type,
    this.area,
    this.region,
    this.subCat,
    this.text,
    this.orders,
  });
  final String category;
  final String? subCategory;
  final String type;
  final String? text;
  final int? region;
  final int? area;
  final int? subCat;
  final List<Order>? orders;
  @override
  Widget build(BuildContext context) {
    return ScreenApp(
      appbar: filterAppbar(context, category, subCategory ?? ""),
      body: BodyFilterScreen(
        type: type,
        area: area,
        region: region,
        subCat: subCat,
        text: text,
        orders: orders ?? [],
      ),
    );
  }
}
