import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kutu_frontend/features/search/data/models/brand_model.dart';
import 'package:kutu_frontend/features/search/data/models/category_model.dart';
import 'package:kutu_frontend/features/search/data/models/type_model.dart';
import 'package:kutu_frontend/features/search/domain/repositories/search_repository.dart';
import 'package:kutu_frontend/features/product/data/models/product_model.dart';
import 'package:kutu_frontend/features/search/data/models/filter_params_model.dart';

part 'filter_event.dart';
part 'filter_state.dart';

class FilterBloc extends Bloc<FilterEvent, FilterState> {
  final SearchRepository searchRepository;

  FilterBloc({required this.searchRepository}) : super(FilterInitial()) {
    on<FilterLoadOptions>((event, emit) async {
      emit(FilterLoading());
      try {
        final results = await Future.wait([
          searchRepository.getAllBrands(),
          searchRepository.getAllCategories(),
          searchRepository.getAllSkinTypes(),
        ]);

        final brands = (results[0] as List<BrandModel>)
            .map((e) => e.name)
            .toList();
        final categories = (results[1] as List<CategoryModel>)
            .map((e) => e.name)
            .toList();
        final skinTypes = (results[2] as List<SkinTypeModel>)
            .map((e) => e.name.trim())
            .toSet()
            .toList();

        emit(
          FilterOptionsLoaded(
            brands: brands,
            categories: categories,
            skinTypes: skinTypes,
          ),
        );
      } catch (e) {
        emit(FilterFailure(e.toString()));
      }
    });

    on<FilterApplied>((event, emit) async {
      emit(FilterLoading());

      try {
        final products = await searchRepository.filterProducts(event.params);
        emit(FilterSuccess(products));
      } catch (e) {
        emit(FilterFailure(e.toString()));
      }
    });
  }
}
