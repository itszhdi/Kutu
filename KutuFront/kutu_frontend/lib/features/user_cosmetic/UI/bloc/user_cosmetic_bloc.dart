import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import 'package:kutu_frontend/features/product/domain/entities/product.dart';
import 'package:kutu_frontend/features/search/data/models/category_model.dart';
import 'package:kutu_frontend/features/search/data/models/cosmetic_type_model.dart';
import 'package:kutu_frontend/features/search/domain/repositories/search_repository.dart';
import 'package:kutu_frontend/features/user_cosmetic/domain/entities/create_user_cosmetic_params.dart';
import 'package:kutu_frontend/features/user_cosmetic/domain/usecases/create_user_cosmetic_usecase.dart';

part 'user_cosmetic_event.dart';
part 'user_cosmetic_state.dart';

class UserCosmeticBloc extends Bloc<UserCosmeticEvent, UserCosmeticState> {
  final CreateUserCosmeticUseCase createUseCase;
  final SearchRepository searchRepository;

  UserCosmeticBloc({
    required this.createUseCase,
    required this.searchRepository,
  }) : super(const UserCosmeticInitial()) {
    on<LoadFormDataEvent>(_onLoadFormData);
    on<CreateUserCosmeticEvent>(_onCreateUserCosmetic);
    on<ProcessOcrEvent>(_onProcessOcr);
  }

  Future<void> _onLoadFormData(
    LoadFormDataEvent event,
    Emitter<UserCosmeticState> emit,
  ) async {
    emit(const FormDataLoading());
    try {
      final categories = await searchRepository.getAllCategories();
      final types = await searchRepository.getAllCosmeticTypes();
      emit(FormDataLoaded(categories: categories, types: types));
    } catch (e) {
      emit(FormDataError(e.toString()));
    }
  }

  Future<void> _onCreateUserCosmetic(
    CreateUserCosmeticEvent event,
    Emitter<UserCosmeticState> emit,
  ) async {
    emit(const UserCosmeticCreating());
    final result = await createUseCase(event.params);
    result.fold(
      (failure) => emit(UserCosmeticCreateError(failure.message)),
      (product) => emit(UserCosmeticCreated(product)),
    );
  }

  Future<void> _onProcessOcr(
    ProcessOcrEvent event,
    Emitter<UserCosmeticState> emit,
  ) async {
    emit(const OcrProcessing());
    final textRecognizer = TextRecognizer(script: TextRecognitionScript.latin);
    try {
      final inputImage = InputImage.fromFilePath(event.imagePath);
      final recognizedText = await textRecognizer.processImage(inputImage);
      final cleaned = _cleanIngredientText(recognizedText.text);
      emit(OcrResult(cleaned));
    } catch (e) {
      emit(OcrError(e.toString()));
    } finally {
      textRecognizer.close();
    }
  }

  String _cleanIngredientText(String raw) {
    String text = raw.replaceAll(RegExp(r'[\r\n]+'), ' ');
    text = text.replaceAll(RegExp(r' {2,}'), ' ');
    text = text.trim();
    final parts = text
        .split(',')
        .map((s) => s.trim())
        .where((s) => s.isNotEmpty)
        .toList();
    return parts.join(', ');
  }
}
