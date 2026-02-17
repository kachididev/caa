import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

class PartnersScreen extends StatefulWidget {
  const PartnersScreen({super.key});

  @override
  State<PartnersScreen> createState() => _PartnersScreenState();
}

class _PartnersScreenState extends State<PartnersScreen> {
  String _searchQuery = '';
  String _selectedCity = 'all';
  String _selectedCategory = 'all';

  final List<Map<String, dynamic>> partners = [
    {
      'id': 1,
      'name': 'Hôtel Fleuve Congo',
      'category': 'hotel',
      'city': 'Kinshasa',
      'discount': '15% de réduction',
      'rating': 4.5,
      'description': 'Hôtel de luxe au cœur de Kinshasa',
      'tier': 'gold',
      'icon': '🏨',
      'image':
          'https://images.unsplash.com/photo-1590381105924-c72589b9ef3f?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHxsdXh1cnklMjBob3RlbCUyMGxvYmJ5fGVufDF8fHx8MTc3MTEzMTM0NHww&ixlib=rb-4.1.0&q=80&w=1080',
    },
    {
      'id': 2,
      'name': 'Restaurant La Terrasse',
      'category': 'restaurant',
      'city': 'Kinshasa',
      'discount': '10% sur l\'addition',
      'rating': 4.3,
      'description': 'Cuisine française et congolaise',
      'tier': 'cobalt',
      'icon': '🍽️',
      'image':
          'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHxyZXN0YXVyYW50IGxvbmd8ZW58MXx8fHwxNzcxMTMxNjI5fA&ixlib=rb-4.1.0&q=80&w=1080',
    },
    {
      'id': 3,
      'name': 'Grand Hôtel de Lubumbashi',
      'category': 'hotel',
      'city': 'Lubumbashi',
      'discount': '20% de réduction',
      'rating': 4.7,
      'description': 'Établissement 5 étoiles',
      'tier': 'diamond',
      'icon': '🏨',
      'image':
          'https://images.unsplash.com/photo-1582719471384-894fbb16e074?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHxtb2Rlcm4lMjBob3RlbCBsb2JieSUyMGF0ZXV4fGVufDF8fHx8MTc3MTEzMTY3Nnw&ixlib=rb-4.1.0&q=80&w=1080',
    },
    {
      'id': 4,
      'name': 'Boutique Safari',
      'category': 'boutique',
      'city': 'Goma',
      'discount': '15% sur tous les articles',
      'rating': 4.2,
      'description': 'Artisanat local et souvenirs',
      'tier': 'wenge',
      'icon': '🛍️',
      'image':
          'https://images.unsplash.com/photo-1572635196237-14b3f281503f?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHxzaG9wcGluZyUyMGFydHN8ZW58MXx8fHwxNzcxMTMxNzA3fA&ixlib=rb-4.1.0&q=80&w=1080',
    },
    {
      'id': 5,
      'name': 'Spa & Wellness Center',
      'category': 'wellness',
      'city': 'Kinshasa',
      'discount': '25% sur les soins',
      'rating': 4.6,
      'description': 'Détente et bien-être',
      'tier': 'gold',
      'icon': '💆',
      'image':
          'https://images.unsplash.com/photo-1604654894610-df63bc536371?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHxzcGElMjBtYXNzYWdlIHJvb218ZW58MXx8fHwxNzcxMTMxNzI5fA&ixlib=rb-4.1.0&q=80&w=1080',
    },
  ];

  List<Map<String, dynamic>> get filteredPartners {
    return partners.where((partner) {
      final matchesSearch =
          partner['name'].toLowerCase().contains(_searchQuery.toLowerCase()) ||
          partner['description'].toLowerCase().contains(
            _searchQuery.toLowerCase(),
          );
      final matchesCity =
          _selectedCity == 'all' ||
          partner['city'].toLowerCase() == _selectedCity.toLowerCase();
      final matchesCategory =
          _selectedCategory == 'all' ||
          partner['category'] == _selectedCategory;
      return matchesSearch && matchesCity && matchesCategory;
    }).toList();
  }

  Color _getTierColor(String tier) {
    switch (tier) {
      case 'wenge':
        return const Color(0xFFDCFCE7);
      case 'cobalt':
        return const Color(0xFFEFF6FF);
      case 'gold':
        return const Color(0xFFFEF3C7);
      case 'diamond':
        return const Color(0xFFF3F4F6);
      default:
        return Colors.grey[100]!;
    }
  }

  Color _getTierTextColor(String tier) {
    switch (tier) {
      case 'wenge':
        return const Color(0xFF059669);
      case 'cobalt':
        return const Color(0xFF0284C7);
      case 'gold':
        return const Color(0xFFD97706);
      case 'diamond':
        return Colors.black87;
      default:
        return Colors.grey[700]!;
    }
  }

  String _getTierLabel(String tier) {
    switch (tier) {
      case 'wenge':
        return 'Wenge+';
      case 'cobalt':
        return 'Cobalt+';
      case 'gold':
        return 'Or+';
      case 'diamond':
        return 'Diamant+';
      default:
        return tier;
    }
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
                colors: [const Color(0xFFDC2626), const Color(0xFFB91C1C)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(32),
                bottomRight: Radius.circular(32),
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFFDC2626).withOpacity(0.25),
                  blurRadius: 16,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            padding: EdgeInsets.fromLTRB(
              24,
              MediaQuery.of(context).padding.top + 16,
              24,
              24,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Partenaires Horizons',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Profitez d\'avantages exclusifs chez nos partenaires',
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.white.withOpacity(0.95),
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
          // Search and Filters
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Search Box
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.08),
                        blurRadius: 12,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: TextField(
                    onChanged: (value) {
                      setState(() => _searchQuery = value);
                    },
                    decoration: InputDecoration(
                      hintText: 'Rechercher un partenaire...',
                      hintStyle: TextStyle(
                        color: Colors.grey[400],
                        fontSize: 14,
                      ),
                      prefixIcon: Icon(
                        LucideIcons.search,
                        color: Colors.grey[400],
                        size: 20,
                      ),
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                // City Filter
                SizedBox(
                  height: 36,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: ['Tous', 'Kinshasa', 'Lubumbashi', 'Goma'].map((
                      city,
                    ) {
                      final cityValue = city == 'Tous' ? 'all' : city;
                      final isSelected = _selectedCity == cityValue;
                      return Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: FilterChip(
                          label: Text(city),
                          selected: isSelected,
                          onSelected: (selected) {
                            setState(() => _selectedCity = cityValue);
                          },
                          backgroundColor: Colors.grey[100],
                          selectedColor: const Color(0xFFDC2626),
                          labelStyle: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                            color: isSelected ? Colors.white : Colors.grey[700],
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                            side: BorderSide.none,
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ],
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
                ButtonSegment<String>(value: 'all', label: Text('Tous')),
                ButtonSegment<String>(value: 'hotel', label: Text('Hôtels')),
                ButtonSegment<String>(
                  value: 'restaurant',
                  label: Text('Restos'),
                ),
                ButtonSegment<String>(value: 'other', label: Text('Autres')),
              ],
              selected: <String>{_selectedCategory},
              onSelectionChanged: (Set<String> newSelection) {
                setState(() => _selectedCategory = newSelection.first);
              },
              style: ButtonStyle(
                textStyle: MaterialStateProperty.all(
                  const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                ),
                backgroundColor: MaterialStateProperty.resolveWith<Color>((
                  Set<MaterialState> states,
                ) {
                  if (states.contains(MaterialState.selected)) {
                    return Colors.white;
                  }
                  return Colors.transparent;
                }),
                foregroundColor: MaterialStateProperty.resolveWith<Color>((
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
                    return BorderSide(color: Colors.grey[200]!, width: 1);
                  }
                  return BorderSide.none;
                }),
              ),
            ),
          ),
          // Partners List
          Expanded(
            child: filteredPartners.isEmpty
                ? Center(
                    child: Text(
                      'Aucun partenaire trouvé',
                      style: TextStyle(fontSize: 16, color: Colors.grey[500]),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: filteredPartners.length + 1,
                    itemBuilder: (context, index) {
                      if (index == filteredPartners.length) {
                        // Recommendation Card at bottom
                        return Padding(
                          padding: const EdgeInsets.only(top: 16),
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
                            child: Row(
                              children: [
                                Icon(
                                  LucideIcons.navigation,
                                  color: const Color(0xFF0284C7),
                                  size: 32,
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      const Text(
                                        '🎯 Recommandation',
                                        style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w600,
                                          color: Colors.black87,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        'Vol vers Goma le 18 Fév ? Découvrez nos partenaires locaux !',
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: Colors.grey[600],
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

                      final partner = filteredPartners[index];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: _PartnerCard(
                          partner: partner,
                          getTierColor: _getTierColor,
                          getTierTextColor: _getTierTextColor,
                          getTierLabel: _getTierLabel,
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _PartnerCard extends StatelessWidget {
  final Map<String, dynamic> partner;
  final Color Function(String) getTierColor;
  final Color Function(String) getTierTextColor;
  final String Function(String) getTierLabel;

  const _PartnerCard({
    required this.partner,
    required this.getTierColor,
    required this.getTierTextColor,
    required this.getTierLabel,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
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
          // Image
          SizedBox(
            width: double.infinity,
            height: 140,
            child: ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(16),
                topRight: Radius.circular(16),
              ),
              child: partner['image'] != null
                  ? Image.network(
                      partner['image'] as String,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          color: Colors.grey[200],
                          child: Center(
                            child: Text(
                              partner['icon'],
                              style: const TextStyle(fontSize: 48),
                            ),
                          ),
                        );
                      },
                    )
                  : Container(
                      color: Colors.grey[200],
                      child: Center(
                        child: Text(
                          partner['icon'],
                          style: const TextStyle(fontSize: 48),
                        ),
                      ),
                    ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Name and Icon
                Row(
                  children: [
                    Text(partner['icon'], style: const TextStyle(fontSize: 20)),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        partner['name'],
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                // Description
                Text(
                  partner['description'],
                  style: TextStyle(fontSize: 13, color: Colors.grey[600]),
                ),
                const SizedBox(height: 10),
                // Location and Rating
                Row(
                  children: [
                    Icon(LucideIcons.mapPin, size: 14, color: Colors.grey[400]),
                    const SizedBox(width: 4),
                    Text(
                      partner['city'],
                      style: TextStyle(fontSize: 13, color: Colors.grey[600]),
                    ),
                    const Spacer(),
                    Icon(
                      LucideIcons.star,
                      size: 14,
                      color: Colors.yellow[600],
                      fill: Colors.yellow.shade600.a,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      partner['rating'].toString(),
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                // Divider
                Divider(color: Colors.grey[200], height: 1),
                const SizedBox(height: 10),
                // Discount and Tier
                Row(
                  children: [
                    Icon(LucideIcons.tag, size: 16, color: Colors.green[600]),
                    const SizedBox(width: 6),
                    Text(
                      partner['discount'],
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: Colors.green[600],
                      ),
                    ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: getTierColor(partner['tier']),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        getTierLabel(partner['tier']),
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: getTierTextColor(partner['tier']),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
