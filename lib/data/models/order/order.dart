import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:osta_app/data/models/categories/cubit/categories_cubit.dart';

class OrderList {
  final bool status;
  final List<Order> data;

  OrderList({required this.status, required this.data});

  factory OrderList.fromJson(BuildContext context, Map<String, dynamic> json) {
    return OrderList(
      status: json['status'],
      data:
          (json['data'] as List)
              .map((e) => Order.fromJson(context, e))
              .toList(),
    );
  }
}

class Order {
  final int id;
  final int clientId;
  final int? technicianId;
  final String? technicianName;
  final int categoryId;
  final String categoryName;
  final int governorateId;
  final int areaId;
  final double lat;
  final double long;
  final String address;
  final String details;
  final String status;
  final String createdAt;
  final String updatedAt;
  final OrderCategory category;
  final List<OrderSubservice> orderSubservices;
  final String subCategoryName;
  final List<String> orderImages;
  final List<String> offers;

  Order({
    required this.id,
    required this.clientId,
    required this.technicianId,
    required this.categoryId,
    required this.governorateId,
    required this.areaId,
    required this.lat,
    required this.long,
    required this.address,
    required this.details,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    required this.category,
    required this.orderSubservices,
    required this.orderImages,
    required this.offers,
    required this.categoryName,
    required this.subCategoryName,
    required this.technicianName,
  });

  factory Order.fromJson(BuildContext context, Map<String, dynamic> json) {
    var cat = BlocProvider.of<CategoriesCubit>(context).categoryList;
    var categ = cat.singleWhere((element) => element.id == json['category_id']);
    var subcat =
        (json['order_subservices'] as List)
            .map((e) => OrderSubservice.fromJson(e))
            .toList();
    String catName = categ.translations.firstOrNull?.name ?? "";
    String subCategoryName =
        categ.subcategories
            .where(
              (element) => element.id == subcat.firstOrNull?.subcategory.id,
            )
            .toList()
            .singleOrNull
            ?.translations
            .firstOrNull
            ?.name ??
        "";
    return Order(
      categoryName: catName,
      id: json['id'],
      clientId: json['client_id'],
      technicianId: json['technician_id'],
      categoryId: json['category_id'],
      governorateId: json['governorate_id'],
      areaId: json['area_id'],
      lat: (json['lat'] as num).toDouble(),
      long: (json['long'] as num).toDouble(),
      address: json['address'],
      details: json['details'],
      status: json['status'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      category: OrderCategory.fromJson(json['category']),
      orderSubservices: subcat,
      orderImages: List<String>.from(json['order_images']),
      offers: List<String>.from(json['offers']),
      subCategoryName: subCategoryName,
      technicianName: json['technician']?['user']['name'],
    );
  }
}

class OrderCategory {
  final int id;
  final String icon;

  OrderCategory({required this.id, required this.icon});

  factory OrderCategory.fromJson(Map<String, dynamic> json) {
    return OrderCategory(id: json['id'], icon: json['icon']);
  }
}

class OrderSubservice {
  final int id;
  final int orderId;
  final int subcategoryId;
  final String createdAt;
  final String updatedAt;
  final Subcategory subcategory;

  OrderSubservice({
    required this.id,
    required this.orderId,
    required this.subcategoryId,
    required this.createdAt,
    required this.updatedAt,
    required this.subcategory,
  });

  factory OrderSubservice.fromJson(Map<String, dynamic> json) {
    return OrderSubservice(
      id: json['id'],
      orderId: json['order_id'],
      subcategoryId: json['subcategory_id'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      subcategory: Subcategory.fromJson(json['subcategory']),
    );
  }
}

class Subcategory {
  final int id;
  final int categoryId;
  final String icon;

  Subcategory({required this.id, required this.categoryId, required this.icon});

  factory Subcategory.fromJson(Map<String, dynamic> json) {
    return Subcategory(
      id: json['id'],
      categoryId: json['category_id'],
      icon: json['icon'],
    );
  }
}

///api/client/my-orders
///with token
