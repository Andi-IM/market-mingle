import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:lending_system/data/models/product.dart';
import 'package:lending_system/data/models/products.dart';
import 'package:lending_system/presentation/widgets/footer.dart';
import '../widgets/layout_wrapper.dart';
import '../widgets/product_card.dart';

class ProductsPage extends StatefulWidget {
  final String? initialSearch;
  final String? initialCategory;
  final String? initialSort;

  const ProductsPage({
    super.key,
    this.initialSearch,
    this.initialCategory,
    this.initialSort,
  });

  @override
  State<ProductsPage> createState() => _ProductsPageState();
}

class _ProductsPageState extends State<ProductsPage> {
  late TextEditingController _searchController;
  String _selectedCategory = 'All';
  String _sortOption = 'featured';
  List<Product> _filteredProducts = [];
  bool _isFilterOpen = false;

  final List<String> _categories = ['All'];
  final Map<String, String> _sortOptions = {
    'featured': 'Featured',
    'price-asc': 'Price: Low to High',
    'price-desc': 'Price: High to Low',
    'name-asc': 'Name: A to Z',
    'name-desc': 'Name: Z to A',
    'rating': 'Highest Rated',
  };

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController(text: widget.initialSearch ?? '');
    _selectedCategory = widget.initialCategory ?? 'All';
    _sortOption = widget.initialSort ?? 'featured';

    // Get unique categories
    final uniqueCategories = products.map((p) => p.category).toSet().toList();
    _categories.addAll(uniqueCategories);

    _filterProducts();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _filterProducts() {
    List<Product> result = List.from(products);

    // Search filter
    if (_searchController.text.isNotEmpty) {
      final searchTerm = _searchController.text.toLowerCase();
      result = result.where((product) {
        return product.name.toLowerCase().contains(searchTerm) ||
            product.description.toLowerCase().contains(searchTerm);
      }).toList();
    }

    // Category filter
    if (_selectedCategory != 'All') {
      result = result
          .where((product) => product.category == _selectedCategory)
          .toList();
    }

    // Sort
    switch (_sortOption) {
      case 'price-asc':
        result.sort((a, b) => a.price.compareTo(b.price));
        break;
      case 'price-desc':
        result.sort((a, b) => b.price.compareTo(a.price));
        break;
      case 'name-asc':
        result.sort((a, b) => a.name.compareTo(b.name));
        break;
      case 'name-desc':
        result.sort((a, b) => b.name.compareTo(a.name));
        break;
      case 'rating':
        result.sort((a, b) => b.rating.compareTo(a.rating));
        break;
      case 'featured':
      default:
        result.sort(
          (a, b) => (b.featured ? 1 : 0).compareTo(a.featured ? 1 : 0),
        );
        break;
    }

    setState(() {
      _filteredProducts = result;
    });
  }

  void _clearFilters() {
    setState(() {
      _searchController.clear();
      _selectedCategory = 'All';
      _sortOption = 'featured';
    });
    _filterProducts();
  }

  bool get _hasActiveFilters {
    return _searchController.text.isNotEmpty ||
        _selectedCategory != 'All' ||
        _sortOption != 'featured';
  }

  @override
  Widget build(BuildContext context) {
    return LayoutWrapper(
      child: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: 1400),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 48),
                      _buildHeader(),
                      const SizedBox(height: 32),
                      _buildFiltersSection(),
                      const SizedBox(height: 32),
                    ],
                  ),
                ),

                _buildProductsGridSliver(),
                SliverToBoxAdapter(child: const CustomFooter()),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProductsGridSliver() {
    if (_filteredProducts.isEmpty) {
      return SliverFillRemaining(
        hasScrollBody: false,
        child: _buildEmptyState(),
      );
    }

    return SliverLayoutBuilder(
      builder: (context, constraints) {
        int crossAxisCount = 1;
        if (constraints.crossAxisExtent > 1200) {
          crossAxisCount = 4;
        } else if (constraints.crossAxisExtent > 900) {
          crossAxisCount = 3;
        } else if (constraints.crossAxisExtent > 600) {
          crossAxisCount = 2;
        }

        return AnimationLimiter(
          child: SliverGrid.builder(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: crossAxisCount,
              crossAxisSpacing: 24,
              mainAxisSpacing: 25,
              childAspectRatio: .8,
            ),
            itemCount: _filteredProducts.length,
            itemBuilder: (context, index) {
              return AnimationConfiguration.staggeredGrid(
                position: index,
                duration: const Duration(milliseconds: 500),
                columnCount: crossAxisCount,
                child: SlideAnimation(
                  verticalOffset: 20.0,
                  child: FadeInAnimation(
                    child: ProductCard(
                      product: _filteredProducts[index],
                      index: index,
                    ),
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }

  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'All Products',
          style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Text(
          '${_filteredProducts.length} ${_filteredProducts.length == 1 ? 'product' : 'products'} available',
          style: const TextStyle(color: Colors.grey, fontSize: 16),
        ),
      ],
    );
  }

  Widget _buildFiltersSection() {
    return Column(
      children: [
        LayoutBuilder(
          builder: (context, constraints) {
            if (constraints.maxWidth > 1024) {
              return _buildDesktopFilters();
            } else {
              return _buildMobileFilters();
            }
          },
        ),
        if (_isFilterOpen) ...[
          const SizedBox(height: 16),
          _buildExpandableFilters(),
        ],
      ],
    );
  }

  Widget _buildDesktopFilters() {
    return Row(
      children: [
        Expanded(flex: 2, child: _buildSearchField()),
        const SizedBox(width: 16),
        Expanded(child: _buildSortDropdown()),
        const SizedBox(width: 16),
        _buildFilterButton(),
        if (_hasActiveFilters) ...[
          const SizedBox(width: 16),
          _buildClearFiltersButton(),
        ],
      ],
    );
  }

  Widget _buildMobileFilters() {
    return Column(
      children: [
        _buildSearchField(),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(child: _buildSortDropdown()),
            const SizedBox(width: 16),
            _buildFilterButton(),
          ],
        ),
        if (_hasActiveFilters) ...[
          const SizedBox(height: 16),
          _buildClearFiltersButton(),
        ],
      ],
    );
  }

  Widget _buildSearchField() {
    return TextField(
      controller: _searchController,
      decoration: InputDecoration(
        hintText: 'Search products...',
        prefixIcon: const Icon(Icons.search),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 12,
        ),
      ),
      onChanged: (value) => _filterProducts(),
    );
  }

  Widget _buildSortDropdown() {
    return DropdownButtonFormField<String>(
      value: _sortOption,
      decoration: InputDecoration(
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 12,
        ),
      ),
      items: _sortOptions.entries.map((entry) {
        return DropdownMenuItem(value: entry.key, child: Text(entry.value));
      }).toList(),
      onChanged: (value) {
        if (value != null) {
          setState(() {
            _sortOption = value;
          });
          _filterProducts();
        }
      },
    );
  }

  Widget _buildFilterButton() {
    return OutlinedButton.icon(
      onPressed: () {
        setState(() {
          _isFilterOpen = !_isFilterOpen;
        });
      },
      icon: const Icon(Icons.filter_list),
      label: const Text('Filter'),
      style: OutlinedButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      ),
    );
  }

  Widget _buildClearFiltersButton() {
    return TextButton.icon(
      onPressed: _clearFilters,
      icon: const Icon(Icons.clear),
      label: const Text('Clear Filters'),
      style: TextButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      ),
    );
  }

  Widget _buildExpandableFilters() {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Categories',
            style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _categories.map((category) {
              final isSelected = _selectedCategory == category;
              return FilterChip(
                label: Text(category),
                selected: isSelected,
                onSelected: (selected) {
                  setState(() {
                    _selectedCategory = category;
                  });
                  _filterProducts();
                },
                backgroundColor: isSelected
                    ? Theme.of(context).primaryColor
                    : null,
                selectedColor: Theme.of(context).primaryColor,
                labelStyle: TextStyle(color: isSelected ? Colors.white : null),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(48),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.search_off, size: 64, color: Colors.grey.shade400),
            const SizedBox(height: 16),
            const Text(
              'No products found',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 8),
            const Text(
              'Try changing your search or filter criteria',
              style: TextStyle(color: Colors.grey, fontSize: 16),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _clearFilters,
              child: const Text('Clear Filters'),
            ),
          ],
        ),
      ),
    );
  }
}
