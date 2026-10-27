
import 'package:flutter/material.dart';
import 'package:malika/core/m_colors.dart';
import 'package:malika/core/m_text.dart';

class ProductDetailsScreen extends StatefulWidget {
  final String name;
  final String price;
  final String image;

  const ProductDetailsScreen({
    super.key,
    required this.name,
    required this.price,
    required this.image,
  });

  @override
  State<ProductDetailsScreen> createState() =>
      _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  int quantity = 1;
  bool isFavorite = false;
  int selectedColor = 0;
  int selectedFinish = 0;

  Widget specificationRow(String title, String value) {
    final colors = MColors();
    final styles = MText();

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: styles.body.copyWith(
                fontSize: 11,
                color: colors.slateNeutral,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: styles.body.copyWith(fontSize: 11),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = MColors();
    final styles = MText();

    final productColors = [
      colors.slateNeutral,
      colors.inkCharcoal,
      colors.dustyRose,
      colors.mutedTaupe,
    ];

    final finishes = [
      'Gold Brushed',
      'Matte Brass',
    ];

    return Scaffold(
      backgroundColor: colors.canvasBase,
      appBar: AppBar(
        backgroundColor: colors.canvasBase,
        foregroundColor: colors.inkCharcoal,
        title: Column(
          children: [
            Text(
              '𝓜𝓪𝓵𝓲𝓴𝓪',
              style: styles.brandWordmark.copyWith(fontSize: 19),
            ),
            Text(
              'Product Detail',
              style: styles.body.copyWith(
                fontSize: 10,
                color: colors.slateNeutral,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(
              Icons.shopping_bag_outlined,
              color: colors.inkCharcoal,
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: widget.image.startsWith('http')
                    ? Image.network(
                        widget.image,
                        height: 310,
                        width: double.infinity,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            height: 310,
                            width: double.infinity,
                            color: colors.mutedTaupe,
                            child: Center(
                              child: Icon(
                                Icons.image_outlined,
                                color: colors.slateNeutral,
                                size: 50,
                              ),
                            ),
                          );
                        },
                      )
                    : Image.asset(
                        widget.image,
                        height: 310,
                        width: double.infinity,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            height: 310,
                            width: double.infinity,
                            color: colors.mutedTaupe,
                            child: Center(
                              child: Icon(
                                Icons.image_outlined,
                                color: colors.slateNeutral,
                                size: 50,
                              ),
                            ),
                          );
                        },
                      ),
              ),
              Positioned(
                top: 12,
                right: 12,
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      isFavorite = !isFavorite;
                    });
                  },
                  child: CircleAvatar(
                    backgroundColor: colors.cardSurface,
                    child: Icon(
                      isFavorite
                          ? Icons.favorite
                          : Icons.favorite_border,
                      color: colors.dustyRose,
                    ),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          Text(
            'MAISON MALIKA · FLORENCE COLLECTION',
            style: styles.body.copyWith(
              fontSize: 10,
              letterSpacing: 1,
              color: colors.slateNeutral,
            ),
          ),

          const SizedBox(height: 10),

          Text(
            widget.name,
            style: styles.heading.copyWith(fontSize: 27),
          ),

          const SizedBox(height: 8),

          Text(
            widget.price,
            style: styles.subheading.copyWith(
              fontSize: 23,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 22),

          Text(
            'Color',
            style: styles.body.copyWith(
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),

          const SizedBox(height: 12),

          Row(
            children: List.generate(productColors.length, (index) {
              return GestureDetector(
                onTap: () {
                  setState(() {
                    selectedColor = index;
                  });
                },
                child: Container(
                  width: 30,
                  height: 30,
                  margin: const EdgeInsets.only(right: 12),
                  decoration: BoxDecoration(
                    color: productColors[index],
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: selectedColor == index
                          ? colors.dustyRose
                          : colors.canvasBase,
                      width: selectedColor == index ? 2.5 : 1,
                    ),
                  ),
                  child: selectedColor == index
                      ? Icon(
                          Icons.check,
                          color: colors.cardSurface,
                          size: 16,
                        )
                      : null,
                ),
              );
            }),
          ),

          const SizedBox(height: 22),

          Text(
            'Hardware Finish',
            style: styles.body.copyWith(
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),

          const SizedBox(height: 12),

          Wrap(
            spacing: 10,
            children: List.generate(finishes.length, (index) {
              return ChoiceChip(
                label: Text(finishes[index]),
                selected: selectedFinish == index,
                selectedColor: colors.dustyRose,
                backgroundColor: colors.cardSurface,
                side: BorderSide(
                  color: selectedFinish == index
                      ? colors.dustyRose
                      : colors.mutedTaupe,
                ),
                labelStyle: styles.body.copyWith(
                  fontSize: 11,
                  color: selectedFinish == index
                      ? colors.cardSurface
                      : colors.inkCharcoal,
                ),
                onSelected: (value) {
                  setState(() {
                    selectedFinish = index;
                  });
                },
              );
            }),
          ),

          const SizedBox(height: 22),

          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: colors.mutedTaupe,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'AVAILABILITY',
                        style: styles.body.copyWith(
                          fontSize: 10,
                          color: colors.slateNeutral,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          CircleAvatar(
                            radius: 4,
                            backgroundColor: colors.dustyRose,
                          ),
                          const SizedBox(width: 7),
                          Expanded(
                            child: Text(
                              'In Stock · Ships in 2–4 days',
                              style: styles.body.copyWith(fontSize: 11),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () {
                    if (quantity > 1) {
                      setState(() {
                        quantity--;
                      });
                    }
                  },
                  icon: Icon(
                    Icons.remove,
                    size: 17,
                    color: colors.inkCharcoal,
                  ),
                ),
                Text('$quantity', style: styles.body),
                IconButton(
                  onPressed: () {
                    setState(() {
                      quantity++;
                    });
                  },
                  icon: Icon(
                    Icons.add,
                    size: 17,
                    color: colors.inkCharcoal,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          Text(
            'Artisanal Narrative',
            style: styles.subheading.copyWith(fontSize: 21),
          ),

          const SizedBox(height: 10),

          Text(
            'Handcrafted with carefully selected materials and refined finishing. Designed to combine timeless elegance with everyday functionality.',
            style: styles.body.copyWith(
              fontSize: 12,
              height: 1.7,
            ),
          ),

          const SizedBox(height: 24),

          Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: colors.cardSurface,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Specifications',
                  style: styles.subheading.copyWith(fontSize: 15),
                ),
                const SizedBox(height: 10),
                specificationRow('Collection', 'Maison Malika'),
                Divider(color: colors.mutedTaupe),
                specificationRow('Material', 'Premium Materials'),
                Divider(color: colors.mutedTaupe),
                specificationRow('Finish', finishes[selectedFinish]),
                Divider(color: colors.mutedTaupe),
                specificationRow('Availability', 'In Stock'),
              ],
            ),
          ),

          const SizedBox(height: 20),
        ],
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(12),
        color: colors.cardSurface,
        child: SafeArea(
          child: Row(
            children: [
              Container(
                decoration: BoxDecoration(
                  color: colors.mutedTaupe,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: IconButton(
                  onPressed: () {},
                  icon: Icon(
                    Icons.share_outlined,
                    color: colors.inkCharcoal,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: SizedBox(
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            '$quantity item(s) added to bag (Demo)',
                          ),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: colors.dustyRose,
                      foregroundColor: colors.cardSurface,
                      disabledBackgroundColor: colors.dustyRose,
                      disabledForegroundColor: colors.cardSurface,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Add to Bag',
                          style: styles.button.copyWith(
                            color: colors.cardSurface,
                          ),
                        ),
                        Text(
                          widget.price,
                          style: styles.button.copyWith(
                            color: colors.cardSurface,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
