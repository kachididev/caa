import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

class DutyFreeScreen extends StatefulWidget {
  const DutyFreeScreen({super.key});

  @override
  State<DutyFreeScreen> createState() => _DutyFreeScreenState();
}

class _DutyFreeScreenState extends State<DutyFreeScreen> {
  String _searchQuery = '';
  String _selectedCategory = 'all';
  List<Map<String, dynamic>> _cart = [];

  final List<Map<String, dynamic>> products = [
    {
      'id': 1,
      'name': 'Parfum Chanel N°5',
      'category': 'Parfums',
      'price': 12500,
      'miles': 2500,
      'image':
          'https://images.unsplash.com/photo-1594243390941-a9fb34cdcc5c?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHxkdXR5JTIwZnJlZSUyMHNob3BwaW5nJTIwYWlycG9ydHxlbnwxfHx8fDE3NzEyMzA4NDZ8MA&ixlib=rb-4.1.0&q=80&w=1080',
      'inFlight': true,
      'airport': true,
      'hotel': true,
    },
    {
      'id': 2,
      'name': 'Whisky Johnnie Walker Blue',
      'category': 'Alcools',
      'price': 18500,
      'miles': 3700,
      'image':
          'https://images.unsplash.com/photo-1608270861620-7d4d0b305e5c?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHx3aGlza3klMjBib3R0bGV8ZW58MXx8fHwxNzcxMjMwOTA4fA&ixlib=rb-4.1.0&q=80&w=1080',
      'inFlight': true,
      'airport': true,
      'hotel': true,
    },
    {
      'id': 3,
      'name': 'Chocolats Lindt Assortis',
      'category': 'Confiserie',
      'price': 2500,
      'miles': 500,
      'image':
          'https://images.unsplash.com/photo-1599599810694-f3ee315ce662?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHxjaG9jb2xhdGV8ZW58MXx8fHwxNzcxMjMwOTI4fA&ixlib=rb-4.1.0&q=80&w=1080',
      'inFlight': true,
      'airport': true,
      'hotel': false,
    },
    {
      'id': 4,
      'name': 'Montre TAG Heuer',
      'category': 'Montres',
      'price': 125000,
      'miles': 25000,
      'image':
          'https://images.unsplash.com/photo-1523170335684-f032aff56beb?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHx3YXRjaCUyMGx1eHV8ZW58MXx8fHwxNzcxMjMwOTQ4fA&ixlib=rb-4.1.0&q=80&w=1080',
      'inFlight': false,
      'airport': true,
      'hotel': true,
    },
    {
      'id': 5,
      'name': 'Lunettes Ray-Ban Aviator',
      'category': 'Accessoires',
      'price': 15000,
      'miles': 3000,
      'image':
          'https://images.unsplash.com/photo-1572635196237-14b3f281503f?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHxzdygbmdsZXN8ZW58MXx8fHwxNzcxMjMwOTY3fA&ixlib=rb-4.1.0&q=80&w=1080',
      'inFlight': false,
      'airport': true,
      'hotel': true,
    },
    {
      'id': 6,
      'name': 'Cosmétiques Dior Set',
      'category': 'Parfums',
      'price': 8500,
      'miles': 1700,
      'image':
          'https://images.unsplash.com/photo-1599643478518-a784e5dc4c8f?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHxjb3NtZXRpY3N8ZW58MXx8fHwxNzcxMjMwOTg0fA&ixlib=rb-4.1.0&q=80&w=1080',
      'inFlight': true,
      'airport': true,
      'hotel': true,
    },
  ];

  List<Map<String, dynamic>> get filteredProducts {
    return products.where((product) {
      final matchesSearch = product['name'].toLowerCase().contains(
        _searchQuery.toLowerCase(),
      );
      final matchesCategory =
          _selectedCategory == 'all' ||
          product['category'] == _selectedCategory;
      return matchesSearch && matchesCategory;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFEF2F2), // red-50
      body: Column(
        children: [
          // Header with gradient
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [const Color(0xFFFCD34D), const Color(0xFFF97316)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(32),
                bottomRight: Radius.circular(32),
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFFFCD34D).withOpacity(0.25),
                  blurRadius: 16,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            padding: EdgeInsets.fromLTRB(
              24,
              MediaQuery.of(context).padding.top + 16,
              24,
              16,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title and Cart Icon
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Boutique Duty-Free',
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Commandez et recevez à bord',
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.white.withOpacity(0.95),
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                    if (_cart.isNotEmpty)
                      Stack(
                        children: [
                          Icon(
                            LucideIcons.shoppingBag,
                            color: Colors.white,
                            size: 28,
                          ),
                          Positioned(
                            top: -4,
                            right: -4,
                            child: Container(
                              padding: const EdgeInsets.all(4),
                              decoration: BoxDecoration(
                                color: const Color(0xFFDC2626),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                _cart.length.toString(),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 10,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                  ],
                ),
                const SizedBox(height: 12),
                // Search Box
                TextField(
                  onChanged: (value) {
                    setState(() => _searchQuery = value);
                  },
                  decoration: InputDecoration(
                    hintText: 'Rechercher un produit...',
                    hintStyle: TextStyle(color: Colors.white54, fontSize: 14),
                    prefixIcon: Icon(
                      LucideIcons.search,
                      color: Colors.white54,
                      size: 20,
                    ),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 12,
                    ),
                    filled: true,
                    fillColor: Colors.white24,
                  ),
                  style: const TextStyle(color: Colors.white),
                ),
              ],
            ),
          ),
          // Delivery Info Banner, Tabs, and Products (All Scrollable)
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  // Delivery Info Banner
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            const Color(0xFFEFF6FF),
                            const Color(0xFFF3E8FF),
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: const Color(0xFFBFDBFE),
                          width: 1,
                        ),
                      ),
                      child: Column(
                        children: [
                          const Text(
                            '📦 3 Options de Livraison',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: Colors.black87,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              Column(
                                children: [
                                  Icon(
                                    LucideIcons.plane,
                                    color: const Color(0xFF0284C7),
                                    size: 24,
                                  ),
                                  const SizedBox(height: 6),
                                  const Text(
                                    'En Vol',
                                    style: TextStyle(fontSize: 12),
                                  ),
                                ],
                              ),
                              Column(
                                children: [
                                  Icon(
                                    LucideIcons.building2,
                                    color: const Color(0xFFA855F7),
                                    size: 24,
                                  ),
                                  const SizedBox(height: 6),
                                  const Text(
                                    'Aéroport',
                                    style: TextStyle(fontSize: 12),
                                  ),
                                ],
                              ),
                              Column(
                                children: [
                                  Icon(
                                    LucideIcons.hotel,
                                    color: const Color(0xFF16A34A),
                                    size: 24,
                                  ),
                                  const SizedBox(height: 6),
                                  const Text(
                                    'Hôtel',
                                    style: TextStyle(fontSize: 12),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  // Category Tabs
                  Container(
                    width: double.infinity,
                    color: Colors.grey[100],
                    padding: const EdgeInsets.all(12),
                    margin: const EdgeInsets.only(top: 12),
                    child: SegmentedButton<String>(
                      segments: const <ButtonSegment<String>>[
                        ButtonSegment<String>(
                          value: 'all',
                          label: Text('Tous'),
                        ),
                        ButtonSegment<String>(
                          value: 'Parfums',
                          label: Text('Parfums'),
                        ),
                        ButtonSegment<String>(
                          value: 'Alcools',
                          label: Text('Alcools'),
                        ),
                        ButtonSegment<String>(
                          value: 'other',
                          label: Text('Autres'),
                        ),
                      ],
                      selected: <String>{
                        _selectedCategory == 'other'
                            ? (_selectedCategory = 'other')
                            : _selectedCategory,
                      },
                      onSelectionChanged: (Set<String> newSelection) {
                        setState(() => _selectedCategory = newSelection.first);
                      },
                      style: ButtonStyle(
                        textStyle: MaterialStateProperty.all(
                          const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        backgroundColor:
                            MaterialStateProperty.resolveWith<Color>((
                              Set<MaterialState> states,
                            ) {
                              if (states.contains(MaterialState.selected)) {
                                return Colors.white;
                              }
                              return Colors.transparent;
                            }),
                        foregroundColor:
                            MaterialStateProperty.resolveWith<Color>((
                              Set<MaterialState> states,
                            ) {
                              if (states.contains(MaterialState.selected)) {
                                return Colors.black87;
                              }
                              return Colors.grey[600]!;
                            }),
                        side: MaterialStateProperty.resolveWith<BorderSide>((
                          Set<MaterialState> states,
                        ) {
                          if (states.contains(MaterialState.selected)) {
                            return BorderSide(
                              color: Colors.grey[200]!,
                              width: 1,
                            );
                          }
                          return BorderSide.none;
                        }),
                      ),
                    ),
                  ),
                  // Products Grid
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 12,
                            mainAxisSpacing: 12,
                            childAspectRatio: 0.62,
                          ),
                      itemCount: filteredProducts.length + 1,
                      itemBuilder: (context, index) {
                        if (index == filteredProducts.length) {
                          // Payment methods card
                          return Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  const Color(0xFFF0FDF4),
                                  const Color(0xFFEFF6FF),
                                ],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: const Color(0xFFA7F3D0),
                                width: 1,
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Text(
                                  '💳 Paiement\naccepté',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Wrap(
                                  spacing: 4,
                                  runSpacing: 4,
                                  children: [
                                    _paymentBadge('M-Pesa'),
                                    _paymentBadge('Orange'),
                                    _paymentBadge('Airtel'),
                                    _paymentBadge('Miles'),
                                  ],
                                ),
                              ],
                            ),
                          );
                        }

                        final product = filteredProducts[index];
                        return _ProductCard(
                          product: product,
                          onAddToCart: () {
                            setState(() => _cart.add(product));
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  '${product['name']} ajouté au panier',
                                ),
                                duration: const Duration(seconds: 2),
                              ),
                            );
                          },
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: _cart.isNotEmpty
          ? Container(
              padding: const EdgeInsets.only(bottom: 24),
              child: FloatingActionButton.extended(
                backgroundColor: const Color(0xFFCA8A04),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Panier: ${_cart.length} article(s)'),
                    ),
                  );
                },
                icon: Icon(LucideIcons.shoppingBag),
                label: Text(
                  'Voir le Panier (${_cart.length})',
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
            )
          : null,
    );
  }

  Widget _paymentBadge(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
      decoration: BoxDecoration(
        color: Colors.green[100],
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 10,
          color: Colors.green[700],
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}

class _ProductCard extends StatelessWidget {
  final Map<String, dynamic> product;
  final VoidCallback onAddToCart;

  const _ProductCard({required this.product, required this.onAddToCart});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Product Image
          SizedBox(
            width: double.infinity,
            height: 80,
            child: ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
              child: product['image'] != null
                  ? Image.network(
                      product['image'],
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          color: Colors.grey[200],
                          child: Center(
                            child: Icon(
                              LucideIcons.shoppingBag,
                              color: Colors.grey[400],
                              size: 32,
                            ),
                          ),
                        );
                      },
                    )
                  : Container(
                      color: Colors.grey[200],
                      child: Center(
                        child: Icon(
                          LucideIcons.shoppingBag,
                          color: Colors.grey[400],
                          size: 32,
                        ),
                      ),
                    ),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Category Badge
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(3),
                    ),
                    child: Text(
                      product['category'],
                      style: const TextStyle(
                        fontSize: 9,
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                  const SizedBox(height: 4),
                  // Product Name
                  Text(
                    product['name'],
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 3),
                  // Delivery Badges
                  Wrap(
                    spacing: 2,
                    runSpacing: 1,
                    children: _getDeliveryBadges(product),
                  ),
                  const SizedBox(height: 4),
                  // Price and Miles
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${product['price'].toString().replaceAllMapped(RegExp(r'\B(?=(\d{3})+(?!\d))'), (m) => ' ')} FC',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        'ou ${product['miles'].toString().replaceAllMapped(RegExp(r'\B(?=(\d{3})+(?!\d))'), (m) => ' ')} miles',
                        style: TextStyle(
                          fontSize: 9,
                          color: const Color(0xFF0284C7),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  // Add Button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: onAddToCart,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFC58A04),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 4),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ),
                      child: const Text(
                        'Ajouter',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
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
    );
  }

  List<Widget> _getDeliveryBadges(Map<String, dynamic> product) {
    List<Widget> badges = [];

    if (product['inFlight'] == true) {
      badges.add(
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 3, vertical: 1),
          decoration: BoxDecoration(
            color: const Color(0xFFDBeafe),
            borderRadius: BorderRadius.circular(2),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(LucideIcons.plane, size: 8, color: const Color(0xFF0284C7)),
              const SizedBox(width: 2),
              const Text(
                'En Vol',
                style: TextStyle(
                  fontSize: 9,
                  color: Color(0xFF0284C7),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      );
    }

    if (product['airport'] == true) {
      badges.add(
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 3, vertical: 1),
          decoration: BoxDecoration(
            color: const Color(0xFFF3E8FF),
            borderRadius: BorderRadius.circular(2),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                LucideIcons.building2,
                size: 8,
                color: const Color(0xFFA855F7),
              ),
              const SizedBox(width: 2),
              const Text(
                'Aéroport',
                style: TextStyle(
                  fontSize: 9,
                  color: Color(0xFFA855F7),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      );
    }

    if (product['hotel'] == true) {
      badges.add(
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 3, vertical: 1),
          decoration: BoxDecoration(
            color: const Color(0xFFF0FDF4),
            borderRadius: BorderRadius.circular(2),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(LucideIcons.hotel, size: 8, color: const Color(0xFF16A34A)),
              const SizedBox(width: 2),
              const Text(
                'Hôtel',
                style: TextStyle(
                  fontSize: 9,
                  color: Color(0xFF16A34A),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return badges;
  }
}
