import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:kutu_frontend/core/services/image_picker_service.dart';
import 'package:kutu_frontend/features/search/data/models/category_model.dart';
import 'package:kutu_frontend/features/search/data/models/cosmetic_type_model.dart';
import 'package:kutu_frontend/features/user_cosmetic/domain/entities/create_user_cosmetic_params.dart';
import 'package:kutu_frontend/generated/l10n.dart';
import 'package:kutu_frontend/shared/widgets/app_bar.dart';
import 'package:kutu_frontend/shared/widgets/custom_dropdown_field.dart';
import 'package:kutu_frontend/shared/widgets/custom_text_field.dart';
import 'package:kutu_frontend/shared/widgets/main_button.dart';
import '../bloc/user_cosmetic_bloc.dart';

class AddCustomProductView extends StatefulWidget {
  final int? stepNumber;
  final String? categoryName;

  const AddCustomProductView({super.key, this.stepNumber, this.categoryName});

  @override
  State<AddCustomProductView> createState() => _AddCustomProductViewState();
}

class _AddCustomProductViewState extends State<AddCustomProductView> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _brandController = TextEditingController();
  final _compositionController = TextEditingController();

  String? _selectedCategoryName;
  String? _selectedTypeName;
  File? _productPhoto;

  List<CategoryModel> _categories = [];
  List<CosmeticTypeModel> _types = [];

  @override
  void initState() {
    super.initState();
    context.read<UserCosmeticBloc>().add(const LoadFormDataEvent());
  }

  @override
  void dispose() {
    _nameController.dispose();
    _brandController.dispose();
    _compositionController.dispose();
    super.dispose();
  }

  void _showImageSourceActionSheet({required bool isOcr}) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Theme.of(context).colorScheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(8)),
      ),
      builder: (BuildContext context) {
        return SafeArea(
          child: Wrap(
            children: [
              const SizedBox(height: 12),
              ListTile(
                leading: Icon(
                  Icons.camera_alt_outlined,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
                title: Text(
                  S.of(context).takePhotoAction,
                  style: TextStyle(
                    fontSize: 14,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
                onTap: () {
                  Navigator.of(context).pop();
                  isOcr
                      ? _scanComposition(ImageSource.camera)
                      : _pickPhoto(ImageSource.camera);
                },
              ),
              ListTile(
                leading: Icon(
                  Icons.photo_library_outlined,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
                title: Text(
                  S.of(context).pickFromGallery,
                  style: TextStyle(
                    fontSize: 14,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
                onTap: () {
                  Navigator.of(context).pop();
                  isOcr
                      ? _scanComposition(ImageSource.gallery)
                      : _pickPhoto(ImageSource.gallery);
                },
              ),
              const SizedBox(height: 12),
            ],
          ),
        );
      },
    );
  }

  Future<void> _pickPhoto(ImageSource source) async {
    final file = await ImagePickerService().pickAndCropImage(
      context,
      isOcr: false,
      source: source,
    );
    if (file != null) {
      setState(() => _productPhoto = file);
    }
  }

  Future<void> _scanComposition(ImageSource source) async {
    final file = await ImagePickerService().pickAndCropImage(
      context,
      isOcr: true,
      source: source,
    );
    if (file != null) {
      context.read<UserCosmeticBloc>().add(ProcessOcrEvent(file.path));
    }
  }

  void _submit() {
    if (_formKey.currentState!.validate() &&
        _selectedCategoryName != null &&
        _selectedTypeName != null) {
      final category = _categories.firstWhere(
        (c) => c.name == _selectedCategoryName,
      );
      final type = _types.firstWhere((t) => t.name == _selectedTypeName);

      final params = CreateUserCosmeticParams(
        productName: _nameController.text,
        brand: _brandController.text,
        composition: _compositionController.text,
        categoryId: category.id,
        typeId: type.id,
        photo: _productPhoto,
      );
      context.read<UserCosmeticBloc>().add(CreateUserCosmeticEvent(params));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(S.of(context).fillRequiredFields)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: LayerAppBar(title: S.of(context).addOwnProductTitle),
      body: BlocConsumer<UserCosmeticBloc, UserCosmeticState>(
        listener: (context, state) {
          if (state is FormDataLoaded) {
            setState(() {
              _categories = state.categories;
              _types = state.types;
            });
          } else if (state is OcrResult) {
            _compositionController.text = state.text;
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(S.of(context).compositionRecognizedSuccess)),
            );
          } else if (state is UserCosmeticCreated) {
            Navigator.pop(context, state.product);
          } else if (state is UserCosmeticCreateError) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message)));
          } else if (state is OcrError) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message)));
          }
        },
        builder: (context, state) {
          if (state is FormDataLoading ||
              state is UserCosmeticCreating ||
              state is OcrProcessing) {
            return Center(
              child: CircularProgressIndicator(
                color: Theme.of(context).colorScheme.onSurface,
              ),
            );
          }

          final requiredFieldError = S.of(context).requiredFieldError;
          final selectCategoryError = S.of(context).selectCategoryError;
          final selectTypeError = S.of(context).selectTypeError;

          return Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(
                    vertical: 20.0,
                    horizontal: 25.0,
                  ),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Center(
                          child: GestureDetector(
                            onTap: () =>
                                _showImageSourceActionSheet(isOcr: false),
                            child: Container(
                              width: 120,
                              height: 120,
                              decoration: BoxDecoration(
                                color: Theme.of(
                                  context,
                                ).colorScheme.outline.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: Theme.of(
                                    context,
                                  ).colorScheme.onSurface.withOpacity(0.3),
                                ),
                              ),
                              child: _productPhoto != null
                                  ? ClipRRect(
                                      borderRadius: BorderRadius.circular(11),
                                      child: Image.file(
                                        _productPhoto!,
                                        fit: BoxFit.cover,
                                      ),
                                    )
                                  : Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Icon(
                                          Icons.add_a_photo_outlined,
                                          size: 32,
                                          color: Theme.of(
                                            context,
                                          ).colorScheme.outline,
                                        ),
                                        const SizedBox(height: 6),
                                        Text(
                                          S.of(context).photoLabel,
                                          style: TextStyle(
                                            fontSize: 12,
                                            color: Theme.of(
                                              context,
                                            ).colorScheme.outline,
                                          ),
                                        ),
                                      ],
                                    ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 24),

                        CustomTextField(
                          labelText: S.of(context).productNameField,
                          controller: _nameController,
                          validator: (v) =>
                              v == null || v.isEmpty ? requiredFieldError : null,
                        ),
                        const SizedBox(height: 16),

                        CustomDropdownField(
                          labelText: S.of(context).categoryField,
                          value: _selectedCategoryName,
                          items: _categories.map((c) => c.name).toList(),
                          onChanged: (val) =>
                              setState(() => _selectedCategoryName = val),
                          validator: (v) =>
                              v == null ? selectCategoryError : null,
                        ),
                        const SizedBox(height: 16),

                        CustomDropdownField(
                          labelText: S.of(context).productTypeField,
                          value: _selectedTypeName,
                          items: _types.map((t) => t.name).toList(),
                          onChanged: (val) =>
                              setState(() => _selectedTypeName = val),
                          validator: (v) => v == null ? selectTypeError : null,
                        ),
                        const SizedBox(height: 16),

                        CustomTextField(
                          labelText: S.of(context).brandOptionalField,
                          controller: _brandController,
                        ),
                        const SizedBox(height: 16),

                        CustomTextField(
                          labelText: S.of(context).compositionInciField,
                          controller: _compositionController,
                          maxLines: 3,
                          suffix: IconButton(
                            icon: Icon(
                              Icons.document_scanner_outlined,
                              color: Theme.of(context).colorScheme.onSurface,
                              size: 20,
                            ),
                            onPressed: () =>
                                _showImageSourceActionSheet(isOcr: true),
                            tooltip: S.of(context).scanCompositionTooltip,
                            padding: EdgeInsets.zero,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.fromLTRB(
                  25,
                  16,
                  25,
                  16 + MediaQuery.of(context).padding.bottom,
                ),
                child: SizedBox(
                  width: double.infinity,
                  child: MainButton(
                    text: S.of(context).addProductButton,
                    onPressed: _submit,
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
