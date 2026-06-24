import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kutu_frontend/features/product/domain/entities/shop.dart';
import 'package:kutu_frontend/features/product/domain/repositories/cosmetic_repository.dart';

// Events
abstract class ShopEvent {}
class FetchShops extends ShopEvent {
  final int cosmeticId;
  FetchShops(this.cosmeticId);
}

// States
abstract class ShopState {}
class ShopInitial extends ShopState {}
class ShopLoading extends ShopState {}
class ShopLoaded extends ShopState {
  final List<Shop> shops;
  ShopLoaded(this.shops);
}
class ShopError extends ShopState {
  final String message;
  ShopError(this.message);
}

// Bloc
class ShopBloc extends Bloc<ShopEvent, ShopState> {
  final CosmeticRepository repository;

  ShopBloc(this.repository) : super(ShopInitial()) {
    on<FetchShops>((event, emit) async {
      emit(ShopLoading());
      final result = await repository.getProductShops(event.cosmeticId);
      result.fold(
        (failure) => emit(ShopError(failure.message)),
        (shops) => emit(ShopLoaded(shops)),
      );
    });
  }
}