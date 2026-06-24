import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:kutu_frontend/core/DI/injection_container.dart';
import 'package:kutu_frontend/features/auth/domain/repositories/auth_repository.dart';
import 'package:kutu_frontend/features/review/UI/bloc/review_bloc.dart';
import 'package:kutu_frontend/generated/l10n.dart';
import 'package:kutu_frontend/shared/widgets/app_bar.dart';
import 'package:kutu_frontend/shared/widgets/main_button.dart';

class AddReviewView extends StatefulWidget {
  final int cosmeticId;

  const AddReviewView({super.key, required this.cosmeticId});

  @override
  State<AddReviewView> createState() => _AddReviewViewState();
}

class _AddReviewViewState extends State<AddReviewView> {
  final _textController = TextEditingController();

  int _currentRating = 0;
  String? _username;
  final List<File> _selectedImages = [];
  final ImagePicker _picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    try {
      final authRepo = sl<AuthRepository>();
      final user = await authRepo.getCurrentUser();
      if (mounted) {
        setState(() {
          _username = user.username;
        });
      }
    } catch (e) {
      debugPrint("Ошибка загрузки пользователя: $e");
    }
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final List<XFile> images = await _picker.pickMultiImage();
    if (images.isNotEmpty) {
      setState(() {
        _selectedImages.addAll(images.map((e) => File(e.path)));
      });
    }
  }

  String _getLocalizedError(String errorKey, S s) {
    if (errorKey == 'errPostReview') return s.errPostReview;
    return errorKey;
  }

  void _submitReview(S s) {
    if (_textController.text.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(s.msgEnterText)));
      return;
    }
    if (_currentRating == 0) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(s.msgSetRating)));
      return;
    }

    context.read<ReviewsBloc>().add(
      AddReviewEvent(
        cosmeticId: widget.cosmeticId,
        username: _username ?? s.anonymousUser,
        mark: _currentRating,
        reviewText: _textController.text,
        photos: _selectedImages,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);

    return BlocListener<ReviewsBloc, ReviewsState>(
      listener: (context, state) {
        if (state is ReviewAddedSuccess) {
          Navigator.pop(context);
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(s.msgReviewPublished)));
        } else if (state is ReviewsError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(_getLocalizedError(state.message, s))),
          );
        }
      },
      child: Scaffold(
        backgroundColor: Theme.of(context).colorScheme.surface,
        appBar: LayerAppBar(title: s.addReviewTitle),
        body: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 24,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      s.labelYourRating,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 15),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(5, (index) {
                        final isSelected = index < _currentRating;
                        return IconButton(
                          iconSize: 45,
                          padding: const EdgeInsets.symmetric(horizontal: 4),
                          icon: Icon(
                            Icons.star,
                            color: isSelected
                                ? Theme.of(context).colorScheme.onSurface
                                : Theme.of(context).colorScheme.outline,
                          ),
                          onPressed: () {
                            setState(() {
                              _currentRating = index + 1;
                            });
                          },
                        );
                      }),
                    ),
                    const SizedBox(height: 30),

                    Text(
                      s.labelReviewText,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: _textController,
                      maxLines: 6,
                      keyboardType: TextInputType.multiline,
                      style: Theme.of(context).textTheme.bodyMedium,
                      decoration: InputDecoration(
                        hintText: s.hintReviewText,
                        hintStyle: TextStyle(
                          color: Theme.of(context).colorScheme.outline,
                        ),
                        contentPadding: const EdgeInsets.all(16),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(
                            color: Theme.of(context).colorScheme.outline,
                            width: 1,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(
                            color: Theme.of(context).colorScheme.onSurface,
                            width: 1.5,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 30),

                    Text(
                      s.labelPhotos,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),

                    if (_selectedImages.isNotEmpty) ...[
                      SizedBox(
                        height: 90,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemCount: _selectedImages.length,
                          separatorBuilder: (_, __) =>
                              const SizedBox(width: 10),
                          itemBuilder: (context, index) {
                            final file = _selectedImages[index];
                            return Stack(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(8),
                                  child: Image.file(
                                    file,
                                    width: 90,
                                    height: 90,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                Positioned(
                                  right: 4,
                                  top: 4,
                                  child: GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        _selectedImages.remove(file);
                                      });
                                    },
                                    child: Container(
                                      padding: const EdgeInsets.all(4),
                                      decoration: BoxDecoration(
                                        color: Theme.of(context)
                                            .colorScheme
                                            .onSurface
                                            .withOpacity(0.8),
                                        shape: BoxShape.circle,
                                      ),
                                      child: Icon(
                                        Icons.close,
                                        color: Theme.of(
                                          context,
                                        ).colorScheme.surface,
                                        size: 14,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 16),
                    ],

                    GestureDetector(
                      onTap: _pickImage,
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: Theme.of(context).colorScheme.outline,
                            width: 1,
                          ),
                          borderRadius: BorderRadius.circular(12),
                          color: Theme.of(context).colorScheme.surface,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.add_a_photo_outlined,
                              color: Theme.of(context).colorScheme.onSurface,
                            ),
                            const SizedBox(width: 10),
                            Text(
                              _selectedImages.isEmpty
                                  ? s.btnAddPhoto
                                  : s.btnAddMorePhotos,
                              style: TextStyle(
                                color: Theme.of(context).colorScheme.onSurface,
                                fontWeight: FontWeight.w500,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: BlocBuilder<ReviewsBloc, ReviewsState>(
                  builder: (context, state) {
                    final isLoading = state is ReviewAdding;

                    return MainButton(
                      text: isLoading ? s.btnPublishing : s.btnPublish,
                      onPressed: isLoading ? () {} : () => _submitReview(s),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
