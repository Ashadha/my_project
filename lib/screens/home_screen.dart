import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../models/product.dart';
import '../providers/auth_provider.dart';
import '../providers/cart_provider.dart';
import '../providers/product_provider.dart';
import '../theme/app_colors.dart';
import '../utils/app_routes.dart';
import '../utils/responsive.dart';
import '../utils/seed_data.dart';
import '../widgets/home_product_card.dart';
import '../widgets/primary_button.dart';

/// Home: search header, categories, featured carousel, recommended grid (Stitch `home`).
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static IconData _categoryIcon(String key) {
    switch (key) {
      case 'devices':
        return Icons.devices_rounded;
      case 'apparel':
        return Icons.checkroom_rounded;
      case 'chair':
        return Icons.chair_rounded;
      case 'diamond':
        return Icons.diamond_rounded;
      case 'auto_awesome':
        return Icons.auto_awesome_rounded;
      case 'watch':
        return Icons.watch_rounded;
      default:
        return Icons.category_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);
    final h = r.horizontalPadding;
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    final categories = [
      {'label': 'Devices', 'icon': 'devices'},
      {'label': 'Apparel', 'icon': 'apparel'},
      {'label': 'Home', 'icon': 'chair'},
      {'label': 'Jewelry', 'icon': 'diamond'},
      {'label': 'Curated', 'icon': 'auto_awesome'},
      {'label': 'Watches', 'icon': 'watch'},
    ];

    return ColoredBox(
      color: AppColors.background,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(height: MediaQuery.paddingOf(context).top),
          const _HomeTopBar(),
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(h, 24, h, 120 + bottomInset),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'The Nocturnal Boutique',
                    style: GoogleFonts.manrope(
                      fontSize: 36,
                      fontWeight: FontWeight.w900,
                      color: AppColors.primary,
                      letterSpacing: -1,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Curated aesthetics for the sophisticated dweller.',
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      color: AppColors.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 40),
                  SizedBox(
                    height: 112,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: categories.length,
                      separatorBuilder: (_, _) => const SizedBox(width: 24),
                      itemBuilder: (context, i) {
                        final c = categories[i];
                        return Column(
                          children: [
                            Material(
                              color: AppColors.surfaceContainerHigh,
                              shape: const CircleBorder(),
                              elevation: 4,
                              shadowColor: Colors.black54,
                              child: InkWell(
                                customBorder: const CircleBorder(),
                                onTap: () => Navigator.pushNamed(
                                  context,
                                  AppRoutes.productListing,
                                ),
                                child: Ink(
                                  width: 64,
                                  height: 64,
                                  decoration: const BoxDecoration(
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(
                                    _categoryIcon(c['icon']!),
                                    size: 32,
                                    color: AppColors.primary,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              c['label']!,
                              style: GoogleFonts.inter(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: AppColors.onSurfaceVariant,
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 32),
                  Consumer<ProductProvider>(
                    builder: (context, productProvider, _) {
                      final products = productProvider.products;
                      final featured = products.take(2).toList();
                      if (productProvider.isLoading && products.isEmpty) {
                        return const SizedBox(
                          height: 384,
                          child: Center(child: CircularProgressIndicator()),
                        );
                      }
                      return SizedBox(
                        height: 384,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          padding: const EdgeInsets.symmetric(horizontal: 4),
                          itemCount: featured.length,
                          separatorBuilder: (_, _) => const SizedBox(width: 32),
                          itemBuilder: (context, i) {
                            return _FeaturedCard(
                              width: r.featuredCardWidth,
                              product: featured[i],
                              gradientPrimary: i == 0,
                            );
                          },
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 48),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Recommended for You',
                              style: GoogleFonts.manrope(
                                fontSize: 24,
                                fontWeight: FontWeight.w800,
                                color: AppColors.onSurface,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Based on your nocturnal taste.',
                              style: GoogleFonts.inter(
                                fontSize: 14,
                                color: AppColors.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                      TextButton(
                        onPressed: () => Navigator.pushNamed(
                          context,
                          AppRoutes.productListing,
                        ),
                        child: Text(
                          'View All',
                          style: GoogleFonts.inter(
                            fontSize: 14,
                            fontWeight: FontWeight.w800,
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),
                  Consumer<ProductProvider>(
                    builder: (context, productProvider, _) {
                      final products = productProvider.products;
                      final recommended = products.skip(2).take(4).toList();
                      if (productProvider.isLoading && products.isEmpty) {
                        return const Center(child: CircularProgressIndicator());
                      }
                      return GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              mainAxisSpacing: 48,
                              crossAxisSpacing: 24,
                              childAspectRatio: 0.58,
                            ),
                        itemCount: recommended.length,
                        itemBuilder: (context, i) {
                          final p = recommended[i];
                          return HomeProductCard(
                            product: p,
                            onAddTap: () =>
                                context.read<CartProvider>().addProduct(p),
                            onCardTap: () => Navigator.pushNamed(
                              context,
                              AppRoutes.productDetail,
                              arguments: p,
                            ),
                          );
                        },
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HomeTopBar extends StatefulWidget {
  const _HomeTopBar();

  @override
  State<_HomeTopBar> createState() => _HomeTopBarState();
}

class _HomeTopBarState extends State<_HomeTopBar> {  

  @override
  Widget build(BuildContext context) {
    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          height: 64,
          decoration: BoxDecoration(
            color: AppColors.glassOverlay,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.5),
                blurRadius: 30,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceContainerLow,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.search_rounded,
                        size: 20,
                        color: AppColors.onSurfaceVariant,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: TextField(
                          style: GoogleFonts.inter(
                            fontSize: 14,
                            color: AppColors.onSurface,
                          ),
                          decoration: InputDecoration(
                            isDense: true,
                            border: InputBorder.none,
                            hintText: 'Search the boutique...',
                            hintStyle: GoogleFonts.inter(
                              fontSize: 14,
                              color: AppColors.onSurfaceVariant,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 8),
              IconButton(
                onPressed: () {},
                style: IconButton.styleFrom(
                  foregroundColor: AppColors.primary,
                  backgroundColor: AppColors.primary.withValues(alpha: 0.1),
                  minimumSize: const Size(36, 36),
                  padding: EdgeInsets.zero,
                ),
                icon: const Icon(Icons.notifications_none_rounded, size: 20),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FeaturedCard extends StatelessWidget {
  const _FeaturedCard({
    required this.width,
    required this.product,
    required this.gradientPrimary,
  });

  final double width;
  final Product product;
  final bool gradientPrimary;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            decoration: BoxDecoration(
              color: AppColors.surfaceContainerLow,
              borderRadius: BorderRadius.circular(48),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  (gradientPrimary ? AppColors.primary : AppColors.secondary)
                      .withValues(alpha: 0.1),
                  Colors.transparent,
                ],
              ),
            ),
            child: Stack(
              children: [
                Positioned(
                  top: -24,
                  right: -24,
                  child: SizedBox(
                    width: width * 0.42,
                    height: 320,
                    child: Transform.rotate(
                      angle: gradientPrimary ? 0.2 : -0.2,
                      child: Image.network(
                        product.imageUrl,
                        fit: BoxFit.contain,
                        errorBuilder: (_, _, _) => const SizedBox(),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  left: 40,
                  right: width * 0.42,
                  bottom: 40,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (product.badge != null)
                        Text(
                          product.badge!.toUpperCase(),
                          style: GoogleFonts.inter(
                            fontSize: 10,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 3,
                            color: product.badgeIsTertiary
                                ? AppColors.tertiary
                                : AppColors.secondary,
                          ),
                        ),
                      if (product.badge != null) const SizedBox(height: 8),
                      Text(
                        product.name,
                        style: GoogleFonts.manrope(
                          fontSize: 28,
                          fontWeight: FontWeight.w800,
                          height: 1.1,
                          color: AppColors.onSurface,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        product.subtitle,
                        style: GoogleFonts.inter(
                          fontSize: 14,
                          color: AppColors.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 24),
                      PrimaryButton(
                        label: gradientPrimary ? 'Shop Now' : 'Pre-Order',
                        fullWidth: false,
                        verticalPadding: 12,
                        textStyle: GoogleFonts.manrope(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: AppColors.onPrimary,
                        ),
                        onPressed: () => Navigator.pushNamed(
                          context,
                          AppRoutes.productDetail,
                          arguments: product,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
