import 'package:flutter/material.dart';
import 'package:lending_system/data/store/cart_store.dart';
import 'package:lending_system/presentation/widgets/buttons/link_button.dart';
import 'package:provider/provider.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class CustomNavbar extends StatefulWidget {
  const CustomNavbar({super.key});

  @override
  State<CustomNavbar> createState() => _CustomNavbarState();
}

class _CustomNavbarState extends State<CustomNavbar>
    with TickerProviderStateMixin {
  bool _isScrolled = false;
  bool _isMobileMenuOpen = false;
  late ScrollController _scrollController;
  late final AnimationController _arrowController;
  late final Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _scrollController.addListener(_onScroll);

    _arrowController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 250),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _arrowController,
      curve: Curves.easeInOut,
    );
  }

  void _onScroll() {
    if (_scrollController.offset > 10 && !_isScrolled) {
      setState(() => _isScrolled = true);
    } else if (_scrollController.offset <= 10 && _isScrolled) {
      setState(() => _isScrolled = false);
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _arrowController.dispose();
    super.dispose();
  }

  void _toggleMenu() {
    setState(() {
      _isMobileMenuOpen = !_isMobileMenuOpen;
      if (_isMobileMenuOpen) {
        _arrowController.forward();
      } else {
        _arrowController.reverse();
      }
    });
  }

  Widget _createMobileNav(String title, String route, IconData icon) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      onTap: () {
        Navigator.pushNamed(context, route);
      },
    );
  }

  Widget _buildAccordionContent() {
    return SizeTransition(
      sizeFactor: _fadeAnimation,
      axisAlignment: -1.0,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(vertical: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _createMobileNav('Home', '/', LucideIcons.house),
            _createMobileNav('Products', '/products', LucideIcons.package),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          decoration: BoxDecoration(
            color: _isScrolled
                ? Colors.white.withValues(alpha: .9)
                : Colors.transparent,
            boxShadow: _isScrolled
                ? [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: .1),
                      blurRadius: 10,
                      offset: const Offset(0, 2),
                    ),
                  ]
                : null,
          ),
          child: SafeArea(
            child: Container(
              constraints: BoxConstraints(maxWidth: 1400),
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: SizedBox(
                height: 64,
                child: Row(
                  children: [
                    // Logo
                    LinkButton(
                      onPressed: () => Navigator.pushNamedAndRemoveUntil(
                        context,
                        '/',
                        (route) => false,
                      ),
                      text: 'MarketMingle',
                      noHover: true,
                      textStyle: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w600,
                        letterSpacing: -0.5,
                      ),
                    ),

                    const Spacer(),

                    // Desktop Navigation
                    if (MediaQuery.of(context).size.width > 768)
                      ..._buildDesktopNav(),

                    const Spacer(),

                    // Cart Button
                    Consumer<CartStore>(
                      builder: (context, cartStore, _) {
                        return Stack(
                          children: [
                            IconButton(
                              onPressed: () => cartStore.openCart(),
                              icon: const Icon(Icons.shopping_cart_outlined),
                              iconSize: 24,
                            ),
                            if (cartStore.itemCount > 0)
                              Positioned(
                                right: 6,
                                top: 6,
                                child: Container(
                                  padding: const EdgeInsets.all(4),
                                  decoration: BoxDecoration(
                                    color: Theme.of(context).primaryColor,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  constraints: const BoxConstraints(
                                    minWidth: 20,
                                    minHeight: 20,
                                  ),
                                  child: Text(
                                    cartStore.itemCount.toString(),
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                              ),
                          ],
                        );
                      },
                    ),

                    // Mobile Menu Button
                    if (MediaQuery.of(context).size.width <= 768)
                      IconButton(
                        onPressed: _toggleMenu,
                        icon: AnimatedSwitcher(
                          duration: const Duration(milliseconds: 250),
                          transitionBuilder: (child, animation) =>
                              RotationTransition(
                                turns: animation,
                                child: FadeTransition(
                                  opacity: animation,
                                  child: child,
                                ),
                              ),
                          child: Icon(
                            _isMobileMenuOpen
                                ? LucideIcons.x
                                : LucideIcons.menu,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
        if (MediaQuery.of(context).size.width <= 768 && _isMobileMenuOpen)
          _buildAccordionContent(),
      ],
    );
  }

  List<Widget> _buildDesktopNav() {
    return [
      _buildNavItem('Home', '/'),
      const SizedBox(width: 24),
      _buildNavItem('Products', '/products'),
      const SizedBox(width: 24),
    ];
  }

  Widget _buildNavItem(String title, String route) {
    return LinkButton(
      onPressed: () => Navigator.pushNamed(context, route),
      text: title,
      textStyle: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
    );
  }
}
