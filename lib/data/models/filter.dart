class FilterByRegionAndSubCategory {
  final int subcategoryId;
  final String languageCode;
  final int governorateId;
  final int areaId;

  FilterByRegionAndSubCategory({
    required this.subcategoryId,
    required this.languageCode,
    required this.governorateId,
    required this.areaId,
  });
  Map<String, dynamic> toJson() => {
    'subcategory_id': subcategoryId,
    'language_code': languageCode,
    'governorate_id': governorateId,
    'area_id': areaId,
  };
}

///without token
///11111111111111111
///api/top-rated-technicians?language_code=ar
///ar , en
///
///222222222222222222
///api/techniciansbyfilters
// {
//     "subcategory_id" : 1,
//     "language_code" : "ar" ,
//     "governorate_id" :1,
//     "area_id":1
// }
///
///3333333333333333333
///api/search-technicians?query=سمارت
///any text
///
///44444444444444444444
///api/nearby-or-by-governorate?latitude=34555&longitude=34555&language_code=ar
///
///55555555555555555555
////api/nearby-or-by-governorate?governorate_id=1&language_code=ar&area_id=1
