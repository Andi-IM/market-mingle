import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:lending_system/presentation/widgets/buttons/animated_hover_button.dart';
import 'package:lending_system/presentation/widgets/footer.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import '../widgets/layout_wrapper.dart';
import '../widgets/product_card.dart';
import 'package:lending_system/data/models/product.dart';
import 'package:lending_system/data/models/products.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    final featuredProducts = products
        .where((product) => product.featured)
        .toList();

    return LayoutWrapper(
      child: SingleChildScrollView(
        child: Column(
          children: [
            _buildHeroSection(context),
            _buildFeaturesSection(context),
            _buildFeaturedProductsSection(context, featuredProducts),
            _buildCTASection(context),
            const CustomFooter(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeroSection(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [Color(0xFFF0F9FF), Color(0xFFEEF2FF)],
        ),
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1400),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 80),
            child: LayoutBuilder(
              builder: (context, constraints) {
                if (constraints.maxWidth > 768) {
                  return _buildDesktopHero(context);
                } else {
                  return _buildMobileHero(context);
                }
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDesktopHero(BuildContext context) {
    return Container(
      constraints: BoxConstraints(maxWidth: 1400),
      child: Row(
        children: [
          Expanded(
            child: AnimationLimiter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: AnimationConfiguration.toStaggeredList(
                  duration: const Duration(milliseconds: 500),
                  childAnimationBuilder: (widget) => SlideAnimation(
                    verticalOffset: 20.0,
                    child: FadeInAnimation(child: widget),
                  ),
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Theme.of(context).primaryColor.withAlpha(25),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        'Premium Shopping Experience',
                        style: TextStyle(
                          color: Theme.of(context).primaryColor,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    const Text(
                      'Discover Products\nThat Elevate Your Life',
                      style: TextStyle(
                        fontSize: 48,
                        fontWeight: FontWeight.bold,
                        height: 1.1,
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Explore our curated collection of premium products designed to enhance your everyday experiences.',
                      style: TextStyle(fontSize: 18, color: Colors.grey),
                    ),
                    const SizedBox(height: 32),
                    Row(
                      children: [
                        Builder(
                          builder: (BuildContext innerContext) {
                            return ShadButtonWithAnimation(
                              onPressed: () {},
                              backgroundColor: ShadTheme.of(
                                innerContext,
                              ).colorScheme.primary,
                              hoverColor: ShadTheme.of(
                                innerContext,
                              ).colorScheme.primary.withValues(alpha: 0.8),
                              child: Row(
                                children: [
                                  Text(
                                    'Shop Now',
                                    style: ShadTheme.of(innerContext)
                                        .textTheme
                                        .p
                                        .copyWith(
                                          color: ShadTheme.of(
                                            innerContext,
                                          ).colorScheme.primaryForeground,
                                        ),
                                  ),
                                  const SizedBox(width: 8),
                                  Icon(
                                    LucideIcons.arrowRight,
                                    color: ShadTheme.of(
                                      innerContext,
                                    ).colorScheme.primaryForeground,
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                        const SizedBox(width: 16),
                        ShadButton.secondary(
                          backgroundColor: Colors.white,
                          onPressed: () {},
                          child: const Text(
                            'Learn More',
                            style: TextStyle(color: Colors.black),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(width: 48),
          Expanded(child: _buildHeroImage(context)),
        ],
      ),
    );
  }

  Widget _buildMobileHero(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: AnimationLimiter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: AnimationConfiguration.toStaggeredList(
                duration: const Duration(milliseconds: 500),
                childAnimationBuilder: (widget) => SlideAnimation(
                  verticalOffset: 20.0,
                  child: FadeInAnimation(child: widget),
                ),
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: Theme.of(context).primaryColor.withAlpha(25),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      'Premium Shopping Experience',
                      style: TextStyle(
                        color: Theme.of(context).primaryColor,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'Discover Products\nThat Elevate Your Life',
                    style: TextStyle(
                      fontSize: 48,
                      fontWeight: FontWeight.bold,
                      height: 1.1,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Explore our curated collection of premium products designed to enhance your everyday experiences.',
                    style: TextStyle(fontSize: 18, color: Colors.grey),
                  ),
                  const SizedBox(height: 32),
                  Row(
                    children: [
                      SizedBox(width: 10),
                      Builder(
                        builder: (BuildContext innerContext) {
                          return ShadButtonWithAnimation(
                            onPressed: () {},
                            backgroundColor: ShadTheme.of(
                              innerContext,
                            ).colorScheme.primary,
                            hoverColor: ShadTheme.of(
                              innerContext,
                            ).colorScheme.primary.withValues(alpha: 0.8),
                            child: Row(
                              children: [
                                Text(
                                  'Shop Now',
                                  style: ShadTheme.of(innerContext).textTheme.p
                                      .copyWith(
                                        color: ShadTheme.of(
                                          innerContext,
                                        ).colorScheme.primaryForeground,
                                      ),
                                ),
                                const SizedBox(width: 8),
                                Icon(
                                  LucideIcons.arrowRight,
                                  color: ShadTheme.of(
                                    innerContext,
                                  ).colorScheme.primaryForeground,
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                      const SizedBox(width: 16),
                      ShadButton.secondary(
                        backgroundColor: Colors.white,
                        onPressed: () {},
                        child: const Text(
                          'Learn More',
                          style: TextStyle(color: Colors.black),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
        _buildHeroImage(context),
        const SizedBox(height: 32),
      ],
    );
  }

  Widget _buildHeroImage(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: AspectRatio(
              aspectRatio: 1,
              child: Image.network(
                'https://images.unsplash.com/photo-1523275335684-37898b6baf30?q=80&w=1599&auto=format',
                fit: BoxFit.cover,
              ),
            ),
          ),
          Positioned(
            right: -24,
            bottom: -24,
            child: Container(
              width: 160,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withAlpha(25),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Premium Watch',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  Text('From \$299', style: TextStyle(color: Colors.grey)),
                ],
              ),
            ),
          ),
          Positioned(
            left: -24,
            top: 60,
            child: Container(
              width: 160,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withAlpha(25),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Top Seller',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  Text('4.9 ★★★★★', style: TextStyle(color: Colors.grey)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeaturesSection(BuildContext context) {
    final features = [
      {
        'icon': Icons.local_shipping,
        'title': 'Free Shipping',
        'description': 'Free shipping on orders over \$50',
      },
      {
        'icon': Icons.security,
        'title': 'Secure Payments',
        'description': 'We use encrypted SSL security',
      },
      {
        'icon': Icons.credit_card,
        'title': 'Easy Returns',
        'description': '30 day money back guarantee',
      },
      {
        'icon': Icons.shopping_bag,
        'title': 'Quality Products',
        'description': 'Curated products, quality ensured',
      },
    ];

    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 64),
      child: Column(
        children: [
          const Text(
            'Why Shop With Us',
            style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          const Text(
            'We provide the best shopping experience with quality products and exceptional service.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey, fontSize: 16),
          ),
          const SizedBox(height: 48),
          LayoutBuilder(
            builder: (context, constraints) {
              int crossAxisCount = 1;
              double childAspectRatio = 2.0;

              if (constraints.maxWidth > 1024) {
                crossAxisCount = 4;
                childAspectRatio = 1.1;
              } else if (constraints.maxWidth > 768) {
                crossAxisCount = 2;
                childAspectRatio = 1.4;
              }

              return GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: crossAxisCount,
                  crossAxisSpacing: crossAxisCount > 1 ? 24 : 16,
                  mainAxisSpacing: 24,
                  childAspectRatio: childAspectRatio,
                ),
                itemCount: features.length,
                itemBuilder: (context, index) {
                  final feature = features[index];
                  return AnimationConfiguration.staggeredGrid(
                    position: index,
                    duration: const Duration(milliseconds: 500),
                    columnCount: crossAxisCount,
                    child: SlideAnimation(
                      verticalOffset: 20.0,
                      child: FadeInAnimation(
                        child: Container(
                          padding: EdgeInsets.all(crossAxisCount > 2 ? 16 : 20),
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey.shade300),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                padding: EdgeInsets.all(
                                  crossAxisCount > 2 ? 10 : 12,
                                ),
                                decoration: BoxDecoration(
                                  color: Theme.of(
                                    context,
                                  ).primaryColor.withAlpha(25),
                                  borderRadius: BorderRadius.circular(50),
                                ),
                                child: Icon(
                                  feature['icon'] as IconData,
                                  size: crossAxisCount > 2 ? 28 : 32,
                                  color: Theme.of(context).primaryColor,
                                ),
                              ),
                              SizedBox(height: crossAxisCount > 2 ? 12 : 16),
                              Text(
                                feature['title'] as String,
                                style: TextStyle(
                                  fontSize: crossAxisCount > 2 ? 16 : 18,
                                  fontWeight: FontWeight.w600,
                                ),
                                textAlign: TextAlign.center,
                              ),
                              SizedBox(height: crossAxisCount > 2 ? 6 : 8),
                              Flexible(
                                child: Text(
                                  feature['description'] as String,
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: Colors.grey,
                                    fontSize: crossAxisCount > 2 ? 13 : 14,
                                  ),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildFeaturedProductsSection(
    BuildContext context,
    List<Product> featuredProducts,
  ) {
    return Container(
      color: Colors.grey.shade50,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 64),
      child: Column(
        children: [
          LayoutBuilder(
            builder: (context, constraints) {
              final isMobile = constraints.maxWidth < 768;
              return Flex(
                direction: isMobile ? Axis.vertical : Axis.horizontal,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: isMobile
                    ? CrossAxisAlignment.start
                    : CrossAxisAlignment.center,
                children: [
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Featured Products',
                        style: TextStyle(
                            fontSize: 32, fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Our most popular products based on sales',
                        style: TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                  if (isMobile) const SizedBox(height: 24),
                  OutlinedButton.icon(
                    onPressed: () =>
                        Navigator.pushNamed(context, '/products'),
                    icon: const Icon(Icons.arrow_forward),
                    label: const Text('View All'),
                    style: isMobile
                        ? OutlinedButton.styleFrom(
                            minimumSize: const Size(double.infinity, 48),
                          )
                        : null,
                  ),
                ],
              );
            },
          ),
          const SizedBox(height: 40),
          LayoutBuilder(
            builder: (context, constraints) {
              int crossAxisCount = 1;
              if (constraints.maxWidth > 1200) {
                crossAxisCount = 4;
              } else if (constraints.maxWidth > 900) {
                crossAxisCount = 3;
              } else if (constraints.maxWidth > 600) {
                crossAxisCount = 2;
              }

              return GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: crossAxisCount,
                  crossAxisSpacing: 24,
                  mainAxisSpacing: 24,
                  childAspectRatio: 0.8,
                ),
                itemCount: featuredProducts.length,
                itemBuilder: (context, index) {
                  return ProductCard(
                    product: featuredProducts[index],
                    index: index,
                  );
                },
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildCTASection(BuildContext context) {
    return Container(
      decoration: BoxDecoration(color: Theme.of(context).primaryColor),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 80),
      child: Stack(
        children: [
          // Background decorations
          Positioned(
            top: 40,
            left: 40,
            child: Container(
              width: 160,
              height: 160,
              decoration: BoxDecoration(
                color: Colors.white.withAlpha(25),
                borderRadius: BorderRadius.circular(80),
              ),
            ),
          ),
          Positioned(
            bottom: 40,
            right: 40,
            child: Container(
              width: 240,
              height: 240,
              decoration: BoxDecoration(
                color: Colors.white.withAlpha(25),
                borderRadius: BorderRadius.circular(120),
              ),
            ),
          ),
          // Content
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 600),
              child: Column(
                children: [
                  const Text(
                    'Ready to Transform Your Shopping Experience?',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Join thousands of satisfied customers who have made our marketplace their go-to destination for quality products.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white.withAlpha(200),
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 32),
                  ElevatedButton(
                    onPressed: () => Navigator.pushNamed(context, '/products'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Theme.of(context).primaryColor,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 32,
                        vertical: 16,
                      ),
                      textStyle: const TextStyle(fontSize: 16),
                    ),
                    child: const Text('Shop Now'),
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
