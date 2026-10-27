
import 'package:flutter/material.dart';
import 'package:malika/core/m_colors.dart';
import 'package:malika/core/m_text.dart';
import 'package:malika/features/products/presentation/screens/product_listing.dart';

class Categories extends StatefulWidget {
  Categories({super.key});

  @override
  State<Categories> createState() => _CategoriesState();
}

class _CategoriesState extends State<Categories> {
  String search = '';

  final List<Map<String, String>> categories = [
    {
      'name': 'Fine Jewelry',
      'image': 'assets/images/Fine Jewelry.png',
    },
    {
      'name': 'Leatherware',
      'image': 'assets/images/Leatherware.png',
    },
    {
      'name': 'Horology',
      'image': 'assets/images/Horology.png',
    },
    {
      'name': 'Silk & Cashmere',
      'image': 'assets/images/Silk & Cashmere.png',
    },
    {
      'name': 'Eyewear',
      'image': 'assets/images/Eyewear.png',
    },
    {
      'name': 'Fragrance & Beauty',
      'image': 'assets/images/Fragrance & Beauty.png',
    },
  ];

  void openProducts() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ProductListingScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = MColors();
    final styles = MText();

    final filteredCategories = categories.where((category) {
      return category['name']!
          .contains(search.toLowerCase());
    }).toList();

    return Scaffold(
      backgroundColor: colors.canvasBase,
      appBar: AppBar(
        backgroundColor: colors.canvasBase,
        elevation: 0,
        title: Text(
          '𝓜𝓪𝓵𝓲𝓴𝓪',
          style: styles.brandWordmark.copyWith(fontSize: 24),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(
              Icons.search,
              color: colors.inkCharcoal,
            ),
          ),
          IconButton(
            onPressed: () {},
            icon: Icon(
              Icons.favorite_border,
              color: colors.inkCharcoal,
            ),
          ),
          IconButton(
            onPressed: () {},
            icon: Icon(
              Icons.person_outline,
              color: colors.inkCharcoal,
            ),
          ),
        ],
      ),
      body: ListView(
        padding: EdgeInsets.all(14),
        children: [
          TextField(
            onChanged: (value) {
              setState(() {
                search = value;
              });
            },
            style: styles.body,
            decoration: InputDecoration(
              hintText: 'Search collections, silk, leather...',
              hintStyle: styles.body.copyWith(
                fontSize: 12,
                color: colors.slateNeutral,
              ),
              prefixIcon: Icon(
                Icons.search,
                color: colors.slateNeutral,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          SizedBox(height: 18),
          Container(
            width: double.infinity,
            height: 160,
            padding: EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: colors.mutedTaupe,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'AUTUMN / WINTER SHOWCASE',
                  style: styles.body.copyWith(
                    fontSize: 10,
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  'The Autumn Salon',
                  style: styles.heading.copyWith(fontSize: 25),
                ),
                SizedBox(height: 8),
                Text(
                  'Discover timeless pieces and modern elegance',
                  style: styles.body.copyWith(fontSize: 12),
                ),
                SizedBox(height: 10),
                InkWell(
                  onTap: openProducts,
                  child: Row(
                    children: [
                      Text(
                        'Explore Collection',
                        style: styles.body.copyWith(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(width: 5),
                      Icon(
                        Icons.arrow_forward,
                        size: 15,
                        color: colors.inkCharcoal,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 24),
          Text(
            'Departments',
            style: styles.heading.copyWith(fontSize: 23),
          ),
          SizedBox(height: 14),
          if (filteredCategories.isEmpty)
            Padding(
              padding: EdgeInsets.all(30),
              child: Center(
                child: Text(
                  'No categories found',
                  style: styles.body,
                ),
              ),
            )
          else
            GridView.builder(
              shrinkWrap: true,
              itemCount: filteredCategories.length,
              gridDelegate:
                  SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemBuilder: (context, index) {
                final category = filteredCategories[index];

                return GestureDetector(
                  onTap: openProducts,
                  child: Container(
                    decoration: BoxDecoration(
                      color: colors.cardSurface,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: ClipRRect(
                            borderRadius: BorderRadius.vertical(
                              top: Radius.circular(12),
                            ),
                            child: Image.asset(
                              category['image']!,
                              width: double.infinity,
                              fit: BoxFit.cover,
                              errorBuilder:
                                  (context, error, stackTrace) {
                                return Container(
                                  width: double.infinity,
                                  color: colors.mutedTaupe,
                                  child: Icon(
                                    Icons.image_outlined,
                                    color: colors.slateNeutral,
                                    size: 35,
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.all(10),
                          child: Column(
                            crossAxisAlignment:
                                CrossAxisAlignment.start,
                            children: [
                              Text(
                                category['name']!,
                                maxLines: 1,
                                style: styles.subheading.copyWith(
                                  fontSize: 16,
                                ),
                              ),
                              SizedBox(height: 5),
                              Row(
                                children: [
                                  Flexible(
                                    child: Text(
                                      'Explore Collection',
                                      style: styles.body.copyWith(
                                        fontSize: 11,
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 5),
                                  Icon(
                                    Icons.arrow_forward,
                                    size: 12,
                                    color: colors.inkCharcoal,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          SizedBox(height: 20),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 1,
        type: BottomNavigationBarType.fixed,
        backgroundColor: colors.cardSurface,
        selectedItemColor: colors.dustyRose,
        unselectedItemColor: colors.slateNeutral,
        selectedLabelStyle: styles.body.copyWith(fontSize: 11),
        unselectedLabelStyle: styles.body.copyWith(fontSize: 11),
        onTap: (index) {
          if (index == 2) {
            openProducts();
          }
        },
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.grid_view),
            label: 'Categories',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_bag_outlined),
            label: 'Products',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
