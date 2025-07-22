import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:osta_app/data/models/categories/cubit/categories_cubit.dart';

import 'ClientModel.dart';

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
  final String? details;
  final String status;
  final String createdAt;
  final String updatedAt;
  final OrderCategory category;
  final List<OrderSubservice> orderSubservices;
  final String subCategoryName;
  final List<OrderImage> orderImages;
  final List<Offer> offers;
  final Technician? technician;
  final TechnicianInfo? technicianInfo;
  //final ClientModel client;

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
    this.technician,
    this.technicianInfo,
    //required this.client,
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
            .firstWhereOrNull(
              (element) => element.id == subcat.firstOrNull?.subcategory.id,
            )
            ?.translations
            .firstOrNull
            ?.name ??
        "";
    // return Order(
    //   categoryName: catName,
    //   id: json['id'],
    //   clientId: json['client_id'],
    //   technicianId: json['technician_id'],
    //   categoryId: json['category_id'],
    //   governorateId: json['governorate_id'],
    //   areaId: json['area_id'],
    //   lat: (json['lat'] as num).toDouble(),
    //   long: (json['long'] as num).toDouble(),
    //   address: json['address'],
    //   details: json['details'],
    //   status: json['status'],
    //   createdAt: json['created_at'],
    //   updatedAt: json['updated_at'],
    //   category: OrderCategory.fromJson(json['category']),
    //   orderSubservices: subcat,
    //   orderImages:
    //       (json['order_images'] as List)
    //           .map((e) => OrderImage.fromJson(e))
    //           .toList(),
    //   offers:
    //       json.containsKey('offers')
    //           ? (json['offers'] as List).map((e) => Offer.fromJson(e)).toList()
    //           : [],
    //   subCategoryName: subCategoryName,
    //   //technicianName: json['technician']?['user']['name'],
    //   technician: json['technician'] != null ? Technician.fromJson(json['technician']) : null,
    // );
    return Order(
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
      //client: ClientModel.fromJson(json['client']),
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      category: OrderCategory.fromJson(json['category']),
      orderSubservices: subcat,
      orderImages: (json['order_images'] as List)
          .map((e) => OrderImage.fromJson(e))
          .toList(),
      offers: json.containsKey('offers')
          ? (json['offers'] as List).map((e) => Offer.fromJson(e)).toList()
          : [],
      categoryName: catName,
      subCategoryName: subCategoryName,
      technicianName: json['technician']?['user']?['name'],
      technician: json['technician'] != null
          ? Technician.fromJson(json['technician'])
          : null,
    );

  }


  factory Order.fromJsonWithoutContext(Map<String, dynamic> json) {
    return Order(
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
      //client: ClientModel.fromJson(json['client']),
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      category: OrderCategory.fromJson(json['category']),
      orderSubservices: (json['order_subservices'] as List)
          .map((e) => OrderSubservice.fromJson(e))
          .toList(),
      orderImages: (json['order_images'] as List)
          .map((e) => OrderImage.fromJson(e))
          .toList(),
      offers: json.containsKey('offers')
          ? (json['offers'] as List).map((e) => Offer.fromJson(e)).toList()
          : [],
      categoryName: '', // أو حطي json['category']?['name'] لو موجود
      subCategoryName: '',
      technicianName: json['technician']?['user']?['name'],
      technician: json['technician'] != null
          ? Technician.fromJson(json['technician'])
          : null,
      technicianInfo: json['technician_info'] != null
          ? TechnicianInfo.fromJson(json['technician_info'])
          : null,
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

class ChatUserInfo {
  final int userId;
  final String name;
  final String image;
  final int technicianId;

  ChatUserInfo({
    required this.userId,
    required this.name,
    required this.image,
    required this.technicianId,
  });
}


class Offer {
  final int id;
  final int orderId;
  final int technicianId;
  final String status;
  final String? note;
  final String createdAt;
  final String updatedAt;
  final Technician technician;

  Offer({
    required this.id,
    required this.orderId,
    required this.technicianId,
    required this.status,
    this.note,
    required this.createdAt,
    required this.updatedAt,
    required this.technician,
  });

  factory Offer.fromJson(Map<String, dynamic> json) {
    return Offer(
      id: json['id'],
      orderId: json['order_id'],
      technicianId: json['technician_id'],
      status: json['status'],
      note: json['note'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      technician: Technician.fromJson(json['technician']),
    );
  }
}

class OrderImage {
  final int id;
  final int orderId;
  final String imagePath;
  final String createdAt;
  final String updatedAt;

  OrderImage({
    required this.id,
    required this.orderId,
    required this.imagePath,
    required this.createdAt,
    required this.updatedAt,
  });

  factory OrderImage.fromJson(Map<String, dynamic> json) {
    return OrderImage(
      id: json['id'],
      orderId: json['order_id'],
      imagePath: json['image_path'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }
}


class Technician {
  final int id;
  final int userId;
  final String providerType;
  final String document;
  final bool isApproved;
  final String profileImage;
  final String description;
  final DateTime createdAt;
  final DateTime updatedAt;
  final TechnicianUser user;

  Technician({
    required this.id,
    required this.userId,
    required this.providerType,
    required this.document,
    required this.isApproved,
    required this.profileImage,
    required this.description,
    required this.createdAt,
    required this.updatedAt,
    required this.user,
  });

  factory Technician.fromJson(Map<String, dynamic> json) {
    return Technician(
      id: json['id'],
      userId: json['user_id'],
      providerType: json['provider_type'],
      document: json['document'],
      isApproved: json['is_approved'] == 1,
      profileImage: json['profile_image'],
      description: json['description'],
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
      user: TechnicianUser.fromJson(json['user']),
    );
  }
}

class TechnicianUser {
  final int id;
  final String name;
  final String? email;
  final String phone;
  final String profileImage;
  final String role;
  final String firebaseKey;
  final String otpKey;
  final bool deleted;
  final DateTime? emailVerifiedAt;
  final DateTime createdAt;
  final DateTime updatedAt;

  TechnicianUser({
    required this.id,
    required this.name,
    this.email,
    required this.phone,
    required this.profileImage,
    required this.role,
    required this.firebaseKey,
    required this.otpKey,
    required this.deleted,
    this.emailVerifiedAt,
    required this.createdAt,
    required this.updatedAt,
  });



  factory TechnicianUser.fromJson(Map<String, dynamic> json) {
    return TechnicianUser(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      phone: json['phone'],
      profileImage: json['profile_image'],
      role: json['role'],
      firebaseKey: json['firebase_key'],
      otpKey: json['otp_key'],
      deleted: json['deleted'] == 1,
      emailVerifiedAt:
          json['email_verified_at'] != null
              ? DateTime.tryParse(json['email_verified_at'])
              : null,
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
    );
  }
}

class TechnicianInfo {
  final int id;
  final String name;
  final String profileImage;

  TechnicianInfo({
    required this.id,
    required this.name,
    required this.profileImage,
  });

  factory TechnicianInfo.fromJson(Map<String, dynamic> json) {
    return TechnicianInfo(
      id: json['id'],
      name: json['name'],
      profileImage: json['profile_image'],
    );
  }
}




