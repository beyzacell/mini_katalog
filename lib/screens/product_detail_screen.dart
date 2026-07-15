import 'package:flutter/material.dart';
import '../models/product.dart';
import '../state/cart_state.dart';
import 'cart_screen.dart';

class ProductDetailScreen extends StatefulWidget {
  final Product product;

  const ProductDetailScreen({super.key, required this.product});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  late String _selectedColor;

  @override
  void initState() {
    super.initState();
    _selectedColor = widget.product.colors.isNotEmpty ? widget.product.colors.first : 'Default';
  }

  Color _getColorFromName(String name) {
    switch (name.toLowerCase()) {
      case 'natural titanium':
        return const Color(0xFFB8B5B0);
      case 'blue titanium':
        return const Color(0xFF2F3C4B);
      case 'white titanium':
        return const Color(0xFFF2F1ED);
      case 'black titanium':
        return const Color(0xFF232426);
      case 'orange':
        return const Color(0xFFFF5E3A);
      case 'yellow':
        return const Color(0xFFFFCC00);
      case 'blue':
        return const Color(0xFF007AFF);
      case 'midnight':
        return const Color(0xFF1E242B);
      case 'space gray':
        return const Color(0xFF53565A);
      case 'silver':
        return const Color(0xFFDDDDDD);
      case 'white':
        return Colors.white;
      case 'starlight':
        return const Color(0xFFF0EAE1);
      case 'pink':
        return const Color(0xFFFF2D55);
      case 'purple':
        return const Color(0xFF5856D6);
      case 'green':
        return const Color(0xFF34C759);
      case 'sand/pink':
        return const Color(0xFFE8C5C8);
      case 'space black':
        return const Color(0xFF1C1D21);
      case 'midnight blue':
        return const Color(0xFF1A2B4C);
      case 'lemon wash':
        return const Color(0xFFE3E4B1);
      case 'cypress green':
        return const Color(0xFF3A5340);
      case 'soft pink':
        return const Color(0xFFF2C6C2);
      case 'stone gray':
        return const Color(0xFF8F8F94);
      case 'mulberry':
        return const Color(0xFF4C2F3C);
      case 'taupe':
        return const Color(0xFF8C7D70);
      case 'evergreen':
        return const Color(0xFF1B3B2B);
      case 'pacific blue':
        return const Color(0xFF1B3B5F);
      case 'saddle brown':
        return const Color(0xFF8B5A2B);
      case 'forest green':
        return const Color(0xFF228B22);
      case 'melon':
        return const Color(0xFFFFA07A);
      case 'ocean blue':
        return const Color(0xFF4682B4);
      case 'slate grey':
        return const Color(0xFF708090);
      case 'citron':
        return const Color(0xFFDFFF00);
      default:
        return Colors.blueGrey;
    }
  }

  @override
  Widget build(BuildContext context) {
    final cart = CartProvider.of(context);

    return Scaffold(
      backgroundColor: const Color(0xFFF9F9FB),
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: Padding(
          padding: const EdgeInsets.only(left: 16.0),
          child: CircleAvatar(
            backgroundColor: Colors.white,
            child: IconButton(
              icon: const Icon(Icons.arrow_back, color: Color(0xFF1E1F20)),
              onPressed: () => Navigator.pop(context),
            ),
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: Stack(
              alignment: Alignment.center,
              children: [
                CircleAvatar(
                  backgroundColor: Colors.white,
                  child: IconButton(
                    icon: const Icon(Icons.shopping_bag_outlined, color: Color(0xFF1E1F20)),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const CartScreen()),
                      );
                    },
                  ),
                ),
                if (cart.itemCount > 0)
                  Positioned(
                    right: 0,
                    top: 2,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: const BoxDecoration(
                        color: Color(0xFFFF5E3A),
                        shape: BoxShape.circle,
                      ),
                      constraints: const BoxConstraints(
                        minWidth: 18,
                        minHeight: 18,
                      ),
                      child: Text(
                        '${cart.itemCount}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Image Preview Area
            Container(
              height: 380,
              width: double.infinity,
              color: Colors.white,
              child: Center(
                child: Hero(
                  tag: 'product_image_${widget.product.id}',
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(32, 100, 32, 32),
                    child: Image.asset(
                      widget.product.imagePath,
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) {
                        IconData iconData = Icons.device_unknown;
                        Color startColor = const Color(0xFFE0E0E0);
                        Color endColor = const Color(0xFFF5F5F5);

                        if (widget.product.category == 'Devices') {
                          iconData = Icons.watch;
                          startColor = const Color(0xFFE8EAF6);
                          endColor = const Color(0xFFC5CAE9);
                        } else if (widget.product.category == 'Audio') {
                          iconData = Icons.headphones;
                          startColor = const Color(0xFFE0F7FA);
                          endColor = const Color(0xFFB2EBF2);
                        } else if (widget.product.category == 'Accessories') {
                          if (widget.product.name.contains('Wallet') || widget.product.name.contains('cüzdan') || widget.product.name.contains('Wallet')) {
                            iconData = Icons.wallet;
                          } else if (widget.product.name.contains('Case') || widget.product.name.contains('kılıf') || widget.product.name.contains('case')) {
                            iconData = Icons.phone_android;
                          } else {
                            iconData = Icons.shopping_bag;
                          }
                          startColor = const Color(0xFFEDE7F6);
                          endColor = const Color(0xFFD1C4E9);
                        }

                        return Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [startColor, endColor],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            shape: BoxShape.circle,
                          ),
                          padding: const EdgeInsets.all(40.0),
                          child: Icon(
                            iconData,
                            size: 80,
                            color: const Color(0xFF1E1F20),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ),
            ),

            // Content Area
            Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(32),
                  topRight: Radius.circular(32),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 32.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title and price
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                widget.product.name,
                                style: const TextStyle(
                                  fontSize: 26,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF1E1F20),
                                  letterSpacing: -0.5,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                widget.product.subtitle,
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.grey[500],
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 16),
                        Text(
                          '\$${widget.product.price.toStringAsFixed(0)}',
                          style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.w900,
                            color: Color(0xFFFF5E3A),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 24),

                    // Description
                    const Text(
                      'Açıklama',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1E1F20),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      widget.product.description,
                      style: TextStyle(
                        fontSize: 15,
                        color: Colors.grey[600],
                        height: 1.5,
                      ),
                    ),

                    const SizedBox(height: 24),

                    // Color Selector
                    if (widget.product.colors.isNotEmpty) ...[
                      const Text(
                        'Renk Seçin',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1E1F20),
                        ),
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        height: 50,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: widget.product.colors.length,
                          itemBuilder: (context, index) {
                            final colorName = widget.product.colors[index];
                            final colorVal = _getColorFromName(colorName);
                            final isSelected = _selectedColor == colorName;

                            return GestureDetector(
                              onTap: () {
                                setState(() {
                                  _selectedColor = colorName;
                                });
                              },
                              child: Container(
                                margin: const EdgeInsets.only(right: 12.0),
                                padding: const EdgeInsets.all(3.0),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: isSelected ? const Color(0xFF1E1F20) : Colors.transparent,
                                    width: 2,
                                  ),
                                ),
                                child: Container(
                                  width: 32,
                                  height: 32,
                                  decoration: BoxDecoration(
                                    color: colorVal,
                                    shape: BoxShape.circle,
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withValues(alpha: 0.1),
                                        blurRadius: 4,
                                        offset: const Offset(0, 2),
                                      ),
                                    ],
                                    border: colorVal == Colors.white
                                        ? Border.all(color: Colors.grey[300]!)
                                        : null,
                                  ),
                                  child: isSelected
                                      ? Icon(
                                          Icons.check,
                                          color: colorVal == Colors.white ? Colors.black : Colors.white,
                                          size: 16,
                                        )
                                      : null,
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 24),
                    ],

                    // Specifications
                    const Text(
                      'Özellikler',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1E1F20),
                      ),
                    ),
                    const SizedBox(height: 12),
                    ...widget.product.specifications.entries.map((entry) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 6.0),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(
                              width: 120,
                              child: Text(
                                entry.key,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF8E8E93),
                                  fontSize: 14,
                                ),
                              ),
                            ),
                            Expanded(
                              child: Text(
                                entry.value,
                                style: const TextStyle(
                                  color: Color(0xFF1E1F20),
                                  fontWeight: FontWeight.w500,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    }),

                    const SizedBox(height: 40),

                    // Add to Cart Button
                    SizedBox(
                      width: double.infinity,
                      height: 56,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF1E1F20),
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          elevation: 0,
                        ),
                        onPressed: () {
                          cart.addToCart(widget.product, color: _selectedColor);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('${widget.product.name} ($_selectedColor) sepete eklendi!'),
                              duration: const Duration(seconds: 2),
                              behavior: SnackBarBehavior.floating,
                              backgroundColor: const Color(0xFF1E1F20),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          );
                        },
                        child: const Text(
                          'Sepete Ekle',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
