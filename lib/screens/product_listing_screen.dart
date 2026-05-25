import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:provider/provider.dart';

import '../models/product.dart';
import '../providers/product_provider.dart';
import '../theme/app_colors.dart';
import '../utils/app_routes.dart';
import '../utils/responsive.dart';
import '../widgets/glass_app_bar.dart';
import '../widgets/listing_product_card.dart';

/// Product grid + filters (Stitch `product_listing`).
class ProductListingScreen extends StatefulWidget {
  const ProductListingScreen({super.key});

  @override
  State<ProductListingScreen> createState() => _ProductListingScreenState();
}

class _ProductListingScreenState extends State<ProductListingScreen> {
  int _filter = 0;

  @override
  Widget build(BuildContext context) {
    final h = Responsive(context).horizontalPadding;
    final bottomInset = MediaQuery.paddingOf(context).bottom;
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: GlassAppBar(
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back_rounded, color: AppColors.primary),
        ),
        title: Text(
          'Midnight Collection',
          style: GoogleFonts.manrope(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: AppColors.primary,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.search_rounded,
                color: AppColors.onSurfaceVariant),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_none_rounded,
                color: AppColors.onSurfaceVariant),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(h, 16, h, 120 + bottomInset),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        _FilterChip(
                          label: 'All Items',
                          selected: _filter == 0,
                          onTap: () {
                            setState(() => _filter = 0);
                            context.read<ProductProvider>().fetchProducts();
                          },
                        ),
                        const SizedBox(width: 12),
                        _FilterChip(
                          label: 'Apparel',
                          selected: _filter == 1,
                          onTap: () {
                            setState(() => _filter = 1);
                            context.read<ProductProvider>().fetchProducts('apparel');
                          },
                        ),
                        const SizedBox(width: 12),
                        _FilterChip(
                          label: 'Accessories',
                          selected: _filter == 2,
                          onTap: () {
                            setState(() => _filter = 2);
                            context.read<ProductProvider>().fetchProducts('accessories');
                          },
                        ),
                        const SizedBox(width: 12),
                        _FilterChip(
                          label: 'Home',
                          selected: _filter == 3,
                          onTap: () {
                            setState(() => _filter = 3);
                            context.read<ProductProvider>().fetchProducts('home');
                          },
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Container(
                  decoration: const BoxDecoration(
                    color: AppColors.surfaceContainerLow,
                    shape: BoxShape.circle,
                  ),
                  child: IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.tune_rounded, color: AppColors.primary),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 48),
            LayoutBuilder(
              builder: (context, c) {
                if (c.maxWidth < 560) {
                  return Column(
                    children: [
                      _ListingHeroBanner(),
                      const SizedBox(height: 24),
                      _CuratedSideCard(),
                    ],
                  );
                }
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(flex: 2, child: _ListingHeroBanner()),
                    const SizedBox(width: 24),
                    Expanded(child: _CuratedSideCard()),
                  ],
                );
              },
            ),
            const SizedBox(height: 48),
            Consumer<ProductProvider>(
              builder: (context, productProvider, child) {
                if (productProvider.isLoading) {
                  return const Center(child: CircularProgressIndicator());
                }
                
                final products = productProvider.products;
                
                return LayoutBuilder(
                  builder: (context, constraints) {
                    if (constraints.maxWidth < 520) {
                      return _AsymmetricColumn(products: products);
                    }
                    return _AsymmetricRow(products: products);
                  },
                );
              },
            ),
            const SizedBox(height: 48),
            Center(
              child: Column(
                children: [
                  const SizedBox(
                    width: 32,
                    height: 32,
                    child: CircularProgressIndicator(
                      strokeWidth: 4,
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'REVEALING MORE BOUTIQUE FINDS',
                    style: GoogleFonts.inter(
                      fontSize: 10,
                      letterSpacing: 3,
                      color: AppColors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected ? AppColors.primary : AppColors.surfaceContainerHigh,
      borderRadius: BorderRadius.circular(999),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(999),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Text(
            label,
            style: GoogleFonts.inter(
              fontSize: 14,
              fontWeight: selected ? FontWeight.w800 : FontWeight.w500,
              color: selected ? AppColors.onPrimaryFixed : AppColors.onSurfaceVariant,
            ),
          ),
        ),
      ),
    );
  }
}

class _ListingHeroBanner extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(48),
      child: SizedBox(
        height: 256,
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.network(
              'https://lh3.googleusercontent.com/aida-public/AB6AXuBe0UmNyS4Mihc0Uouh-rfVri7eMjbD2tuW9w8HyRBpayQuuxia7OOkIz7Kt4LT0J5atuvQ0091xwvrH93g1UNF9UTH7f8kEWkNLU6OzVTVD7lPPJVPEOunC0iqcWSyY7Q2qWIJ8T0RfvkSRRw3wfNoVbm6RgN-kml_NAK_piqVchQU7CUNXiFH2C7layzpNuRcaNbyvIgf1EnNvMNdYg32D6oVPPuVbg9wbtQddN1ykVac05CJ6Y-5ysKDFPlgXUz6dqqWfBjeKB8',
              fit: BoxFit.cover,
              color: Colors.white.withValues(alpha: 0.15),
              colorBlendMode: BlendMode.saturation,
              errorBuilder: (_, _, _) => Container(color: AppColors.surfaceContainerLow),
            ),
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  colors: [
                    AppColors.background,
                    AppColors.background.withValues(alpha: 0),
                  ],
                ),
              ),
            ),
            Positioned(
              left: 32,
              bottom: 32,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: AppColors.tertiary.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(999),
                      border: Border.all(
                        color: AppColors.tertiary.withValues(alpha: 0.3),
                      ),
                    ),
                    child: Text(
                      'MEMBER EXCLUSIVE',
                      style: GoogleFonts.inter(
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 2,
                        color: AppColors.tertiary,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'The Neon Runner\nGenesis Edition',
                    style: GoogleFonts.manrope(
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                      height: 1.05,
                      color: AppColors.onSurface,
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextButton.icon(
                    onPressed: () {},
                    style: TextButton.styleFrom(
                      foregroundColor: AppColors.primary,
                      textStyle: GoogleFonts.inter(
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    icon: const Icon(Icons.arrow_forward_rounded, size: 18),
                    label: const Text('Shop Early Access'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CuratedSideCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 256,
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: AppColors.primary.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(48),
        border: Border.all(color: AppColors.primary.withValues(alpha: 0.1)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.auto_awesome_rounded,
            size: 48,
            color: AppColors.primary,
          ),
          const SizedBox(height: 16),
          Text(
            'Curated for You',
            textAlign: TextAlign.center,
            style: GoogleFonts.manrope(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: AppColors.onSurface,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Personalized selections based on your late-night aesthetic.',
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(
              fontSize: 14,
              color: AppColors.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

class _AsymmetricRow extends StatelessWidget {
  const _AsymmetricRow({required this.products});

  final List<Product> products;

  @override
  Widget build(BuildContext context) {
    Widget card(int index) {
      if (index >= products.length) return const SizedBox.shrink();
      return ListingProductCard(
        product: products[index],
        onTap: () => Navigator.pushNamed(
          context,
          AppRoutes.productDetail,
          arguments: products[index],
        ),
      );
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            children: [
              card(0),
              if (products.length > 2) ...[
                const SizedBox(height: 32),
                card(2),
              ],
            ],
          ),
        ),
        const SizedBox(width: 32),
        Expanded(
          child: Column(
            children: [
              if (products.length > 1) ...[
                Transform.translate(offset: const Offset(0, 32), child: card(1)),
              ],
              if (products.length > 3) ...[
                const SizedBox(height: 32),
                Transform.translate(offset: const Offset(0, 32), child: card(3)),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _AsymmetricColumn extends StatelessWidget {
  const _AsymmetricColumn({required this.products});

  final List<Product> products;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (var i = 0; i < products.length; i++)
          Padding(
            padding: EdgeInsets.only(bottom: 32, top: i.isOdd ? 32 : 0),
            child: ListingProductCard(
              product: products[i],
              onTap: () => Navigator.pushNamed(
                context,
                AppRoutes.productDetail,
                arguments: products[i],
              ),
            ),
          ),
      ],
    );
  }
}
