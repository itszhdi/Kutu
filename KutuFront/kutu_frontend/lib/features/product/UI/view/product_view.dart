import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:kutu_frontend/core/DI/injection_container.dart';
import 'package:kutu_frontend/core/storage/token_storage.dart';
import 'package:kutu_frontend/features/account/UI/bloc/likes/favorites_bloc.dart';
import 'package:kutu_frontend/features/product/UI/bloc/shop_bloc.dart';
import 'package:kutu_frontend/features/product/UI/widgets/conflict_dialog.dart';
import 'package:kutu_frontend/features/product/UI/widgets/product_replace_popup.dart';
import 'package:kutu_frontend/features/product/UI/widgets/similar_product_section.dart';
import 'package:kutu_frontend/features/product/data/models/product_model.dart';
import 'package:kutu_frontend/features/product/domain/entities/shop.dart';
import 'package:kutu_frontend/features/review/UI/bloc/review_bloc.dart';
import 'package:kutu_frontend/features/review/UI/widgets/reviews_list_widget.dart';
import 'package:kutu_frontend/features/schedule/UI/bloc/care/care_bloc.dart';
import 'package:kutu_frontend/features/schedule/domain/entities/care_item_entity.dart';
import 'package:kutu_frontend/shared/widgets/main_button.dart';
import 'package:kutu_frontend/shared/widgets/navigation_button.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:kutu_frontend/generated/l10n.dart';

bool _isUnlimitedType(String type) {
  final lower = type.toLowerCase();
  return lower.contains('крем') ||
      lower.contains('сыворотк') ||
      lower.contains('эссенц') ||
      lower.contains('cream') ||
      lower.contains('serum') ||
      lower.contains('essence') ||
      lower.contains('krem');
}

class ProductView extends StatefulWidget {
  final ProductModel product;

  const ProductView({super.key, required this.product});

  @override
  State<ProductView> createState() => _ProductViewState();
}

class _ProductViewState extends State<ProductView>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  List<CareItemEntity> _careItems = [];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final double imageHeight = MediaQuery.of(context).size.height * 0.5;

    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) =>
              sl<ReviewsBloc>()
                ..add(LoadReviewsEvent(widget.product.cosmeticId)),
        ),
        BlocProvider.value(value: sl<CareBloc>()..add(LoadMyCareEvent())),
      ],
      child: BlocListener<CareBloc, CareState>(
        listener: (context, state) {
          if (state is CareAddSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(S.of(context).productAddedToCareSuccess)),
            );
          } else if (state is CareAddError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Theme.of(context).colorScheme.error,
              ),
            );
          } else if (state is CareNeedsReplacement) {
            final dialogItems = state.isCategoryLimit
                ? state.items
                    .where(
                      (i) => i.cosmetic.category == widget.product.category,
                    )
                    .toList()
                : state.items;
            showDialog(
              context: context,
              builder: (_) => ReplacementDialog(
                items: dialogItems,
                message: state.message,
                product: widget.product,
                careBloc: context.read<CareBloc>(),
              ),
            );
          } else if (state is CareHasConflict) {
            showDialog(
              context: context,
              builder: (_) => ConflictDialog(
                state: state,
                careBloc: context.read<CareBloc>(),
                onGoToSearch: () => context.go('/search'),
              ),
            );
          }
        },
        child: Scaffold(
          backgroundColor: Theme.of(context).colorScheme.surface,
          body: Stack(
            children: [
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                height: imageHeight,
                child: Image.network(
                  widget.product.photo,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => const Center(
                    child: Icon(Icons.image_not_supported, size: 50),
                  ),
                ),
              ),

              Positioned.fill(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      SizedBox(height: imageHeight - 40),
                      Container(
                        decoration: BoxDecoration(
                          color: Theme.of(context).colorScheme.surface,
                          borderRadius: BorderRadius.vertical(
                            top: Radius.circular(20),
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Theme.of(context).colorScheme.outline,
                              blurRadius: 10,
                              offset: Offset(0, -3),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.fromLTRB(
                                20,
                                30,
                                20,
                                20,
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  _buildPriceSection(context),

                                  const SizedBox(height: 20),

                                  TabBar(
                                    controller: _tabController,
                                    labelColor: Theme.of(
                                      context,
                                    ).colorScheme.onSurface,
                                    unselectedLabelColor: Theme.of(
                                      context,
                                    ).colorScheme.outline,
                                    indicatorColor: Theme.of(
                                      context,
                                    ).colorScheme.onSurface,
                                    indicatorSize: TabBarIndicatorSize.label,
                                    labelStyle: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14,
                                    ),
                                    unselectedLabelStyle: const TextStyle(
                                      fontWeight: FontWeight.w400,
                                      fontSize: 14,
                                    ),
                                    isScrollable: true,
                                    tabAlignment: TabAlignment.start,
                                    dividerColor: Colors.transparent,
                                    padding: EdgeInsets.zero,
                                    labelPadding: const EdgeInsets.only(
                                      right: 25,
                                    ),
                                    tabs: [
                                      Tab(text: S.of(context).descriptionLabel),
                                      Tab(text: S.of(context).applicationLabel),
                                      Tab(text: S.of(context).compositionLabel),
                                      Tab(text: S.of(context).whereToBuyLabel),
                                    ],
                                  ),

                                  const SizedBox(height: 20),

                                  AnimatedBuilder(
                                    animation: _tabController,
                                    builder: (context, _) {
                                      return _buildTabContent(
                                        _tabController.index,
                                      );
                                    },
                                  ),

                                  const SizedBox(height: 30),
                                  Divider(
                                    color: Theme.of(
                                      context,
                                    ).colorScheme.outline,
                                    thickness: 0.2,
                                  ),
                                  const SizedBox(height: 10),

                                  _buildBrandRow(context),
                                  _buildInfoRow(
                                    S.of(context).countryLabel,
                                    widget.product.brandCountry ?? "-",
                                  ),

                                  const SizedBox(height: 40),
                                  ProductReviewsSection(
                                    cosmeticId: widget.product.cosmeticId,
                                  ),
                                  const SizedBox(height: 30),
                                ],
                              ),
                            ),
                            SimilarProductsSection(
                              cosmeticId: widget.product.cosmeticId,
                            ),
                            const SizedBox(height: 120),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Positioned(
                top: 50,
                left: 15,
                child: NavigationButton(
                  icon: Icons.arrow_back_ios_new,
                  onPressed: () => context.pop(),
                ),
              ),
              Positioned(
                top: 50,
                right: 15,
                child: _FavoriteButton(product: widget.product),
              ),

              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.surface,
                    boxShadow: [
                      BoxShadow(
                        color: Theme.of(
                          context,
                        ).colorScheme.onSurface.withOpacity(0.05),
                        blurRadius: 10,
                        offset: const Offset(0, -5),
                      ),
                    ],
                  ),
                  child: BlocBuilder<CareBloc, CareState>(
                    builder: (context, state) {
                      if (state is CareLoaded) {
                        _careItems = state.careItems;
                      }

                      return MainButton(
                        text: state is CareLoading
                            ? S.of(context).savingLabel
                            : S.of(context).addToCareButton,
                        onPressed: state is CareLoading
                            ? null
                            : () {
                                if (!_isUnlimitedType(widget.product.type)) {
                                  final conflicts = _careItems
                                      .where(
                                        (i) =>
                                            i.cosmetic.type ==
                                            widget.product.type,
                                      )
                                      .toList();

                                  if (conflicts.isNotEmpty) {
                                    showDialog(
                                      context: context,
                                      builder: (_) => ReplacementDialog(
                                        items: conflicts,
                                        message:
                                            S.of(context).productTypeConflictMessage(widget.product.type),
                                        product: widget.product,
                                        careBloc: context.read<CareBloc>(),
                                      ),
                                    );
                                    return;
                                  }
                                }
                                context.read<CareBloc>().add(
                                  AddCareItemEvent(
                                    cosmeticId: widget.product.cosmeticId,
                                  ),
                                );
                              },
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTabContent(int index) {
    String content = "";
    switch (index) {
      case 0:
        content = widget.product.description ?? S.of(context).noDescription;
        return Text(
          content,
          style: TextStyle(
            fontSize: 14,
            height: 1.5,
            color: Theme.of(context).colorScheme.onSurface,
          ),
        );
      case 1:
        content = widget.product.usage ?? S.of(context).noApplicationInfo;
        return Text(
          content,
          style: TextStyle(
            fontSize: 14,
            height: 1.5,
            color: Theme.of(context).colorScheme.onSurface,
          ),
        );
      case 2:
        content = widget.product.composition ?? S.of(context).noCompositionInfo;
        return Text(
          content,
          style: TextStyle(
            fontSize: 14,
            height: 1.5,
            color: Theme.of(context).colorScheme.onSurface,
          ),
        );
      case 3:
        return BlocProvider(
          create: (context) =>
              sl<ShopBloc>()..add(FetchShops(widget.product.cosmeticId)),
          child: BlocBuilder<ShopBloc, ShopState>(
            builder: (context, state) {
              if (state is ShopLoading) {
                return Center(
                  child: Padding(
                    padding: EdgeInsets.all(20.0),
                    child: CircularProgressIndicator(
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
                  ),
                );
              } else if (state is ShopLoaded) {
                if (state.shops.isEmpty) {
                  return Text(
                    S.of(context).noStoreLinks,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.outline,
                    ),
                  );
                }
                return Column(
                  children: state.shops
                      .map((shop) => _buildShopTile(context, shop))
                      .toList(),
                );
              } else if (state is ShopError) {
                return Text(
                  S.of(context).searchError(state.message),
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                );
              }
              return const SizedBox.shrink();
            },
          ),
        );
    }
    return const SizedBox.shrink();
  }

  String _getShopLogo(String shopName) {
    final formattedName = shopName.toLowerCase().replaceAll(' ', '_');
    return 'assets/images/shops/$formattedName.png';
  }

  Widget _buildShopTile(BuildContext context, Shop shop) {
    return InkWell(
      onTap: () async {
        final Uri url = Uri.parse(shop.link);
        if (await canLaunchUrl(url)) {
          await launchUrl(url, mode: LaunchMode.externalApplication);
        } else {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(S.of(context).failedToOpenLink)),
            );
          }
        }
      },
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 20.0),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: Theme.of(context).colorScheme.onSurface,
              width: 0.5,
            ),
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Theme.of(context).colorScheme.surface,
              ),
              clipBehavior: Clip.antiAlias,
              child: Image.asset(
                _getShopLogo(shop.shopName),
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: Theme.of(context).colorScheme.surface,
                    child: Icon(
                      Icons.shopping_bag_outlined,
                      size: 18,
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
                  );
                },
              ),
            ),
            const SizedBox(width: 15),

            Expanded(
              child: Text(
                shop.shopName,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w500,
                  fontSize: 16,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
            ),

            Icon(
              Icons.open_in_new,
              color: Theme.of(context).colorScheme.outline,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPriceSection(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.product.productName,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: Theme.of(context).colorScheme.onSurface,
                  fontWeight: FontWeight.bold,
                  fontSize: 22,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                S
                    .of(context)
                    .productVolumeMl(
                      widget.product.brand,
                      widget.product.volume!,
                    ),
                style: TextStyle(
                  color: Theme.of(context).colorScheme.outline,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 16),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            RichText(
              textAlign: TextAlign.right,
              text: TextSpan(
                children: [
                  TextSpan(
                    text: widget.product.price,
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: Theme.of(context).colorScheme.onSurface,
                      fontWeight: FontWeight.bold,
                      fontSize: 24,
                    ),
                  ),
                  TextSpan(
                    text: ' ₸',
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontFamily: 'Roboto',
                      color: Theme.of(context).colorScheme.onSurface,
                      fontWeight: FontWeight.bold,
                      fontSize: 24,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Text("$label: ", style: const TextStyle(fontWeight: FontWeight.bold)),
          Text(value),
        ],
      ),
    );
  }

  Widget _buildBrandRow(BuildContext context) {
    final isTappable =
        !widget.product.isUserProduct && widget.product.brandId != 0;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Text(
            "${S.of(context).brandLabel}: ",
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          if (isTappable)
            GestureDetector(
              onTap: () => context.pushNamed(
                'brand-detail',
                extra: widget.product.brandId,
              ),
              child: Text(
                widget.product.brand,
                style: TextStyle(
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
            )
          else
            Text(widget.product.brand),
        ],
      ),
    );
  }
}

class _FavoriteButton extends StatelessWidget {
  final ProductModel product;

  const _FavoriteButton({required this.product});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FavoritesBloc, FavoritesState>(
      builder: (context, state) {
        bool isFavorite = false;
        if (state is FavoritesLoaded) {
          isFavorite = state.originalProducts.any(
            (p) => p.cosmeticId == product.cosmeticId,
          );
        }

        return Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Theme.of(context).colorScheme.surface,
          ),
          child: NavigationButton(
            icon: isFavorite ? Icons.favorite : Icons.favorite_border,
            iconSize: 24,
            onPressed: () {
              final userId = sl<TokenStorage>().getUserId();

              if (userId == null) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(S.of(context).loginToFavorite)),
                );
                return;
              }

              context.read<FavoritesBloc>().add(
                ToggleFavoriteEvent(userId: userId, product: product),
              );
            },
          ),
        );
      },
    );
  }
}
