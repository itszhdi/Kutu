class FilterParamsModel {
  final List<String>? brands;
  final List<String>? categories;
  final List<String>? skinTypes;
  final String? purpose;
  final int? age;
  final int? minPrice;
  final int? maxPrice;
  final bool isPopular;
  final double? minRating;

  FilterParamsModel({
    this.brands,
    this.categories,
    this.skinTypes,
    this.purpose,
    this.age,
    this.minPrice,
    this.maxPrice,
    this.isPopular = false,
    this.minRating,
  });

  factory FilterParamsModel.empty() {
    return FilterParamsModel(
      minPrice: 0,
      maxPrice: 100000,
      isPopular: false,
      minRating: null,
      age: null,
    );
  }

  bool get isDefault {
    final isBrandsEmpty = brands == null || brands!.isEmpty;
    final isCategoriesEmpty = categories == null || categories!.isEmpty;
    final isSkinTypesEmpty = skinTypes == null || skinTypes!.isEmpty;
    final isPurposeEmpty = purpose == null || purpose!.isEmpty;
    final isAgeEmpty = age == null;
    final isRatingEmpty = minRating == null;
    final isPriceDefault =
        (minPrice == null || minPrice == 0) &&
        (maxPrice == null || maxPrice == 100000);

    return isBrandsEmpty &&
        isCategoriesEmpty &&
        isSkinTypesEmpty &&
        isPurposeEmpty &&
        isAgeEmpty &&
        isRatingEmpty &&
        isPriceDefault &&
        !isPopular;
  }

  Map<String, dynamic> toJson() {
    return {
      'brands': brands,
      'categories': categories,
      'skin_types': skinTypes,
      'purpose': purpose,
      'age': age,
      'min_price': minPrice,
      'max_price': maxPrice,
      'is_popular': isPopular,
      'rating': minRating,
    };
  }
}
