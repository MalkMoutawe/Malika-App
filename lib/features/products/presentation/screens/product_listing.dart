
import 'package:flutter/material.dart';
import 'package:malika/core/m_colors.dart';
import 'package:malika/core/m_text.dart';
import 'package:malika/features/category/presentation/screens/categories.dart';
import 'package:malika/features/products/data/product_api.dart';
import 'package:malika/features/products/data/models/product_model.dart';
import 'package:malika/features/products/data/my_products.dart';
import 'package:malika/features/products/presentation/screens/product_details.dart'
    as details;
import 'package:malika/features/products/presentation/widgets/delete_product.dart';

class ProductListingScreen extends StatefulWidget {
  final String? category;

  const ProductListingScreen({
    super.key,
    this.category,
  });

  @override
  State<ProductListingScreen> createState() =>
      _ProductListingScreenState();
}

class _ProductListingScreenState extends State<ProductListingScreen> {
  late Future<List<ProductModel>> productsFuture;

  String search = '';
  bool showMyProducts = false;

  @override
  void initState() {
    super.initState();
    productsFuture = ProductApi().getProducts();
  }

  void addProduct(ProductModel product) {
    setState(() {
      MyProducts.add(product);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${product.name} added to My Products'),
      ),
    );
  }

  void deleteProduct(ProductModel product) {
    showDialog(
      context: context,
      builder: (context) => DeleteProduct(
        productName: product.name,
        onDelete: () {
          setState(() {
            MyProducts.remove(product);
          });

          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('${product.name} removed from My Products'),
            ),
          );
        },
      ),
    );
  }

  Future<void> openDetails(ProductModel product) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => details.ProductDetailsScreen(
          name: product.name,
          price: '\$${product.price}',
          image: product.coverPictureUrl,
        ),
      ),
    );

    if (mounted) {
      setState(() {});
    }
  }

  Widget filterButton(
    String title,
    bool selected,
    VoidCallback onTap,
    MColors colors,
    MText styles,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 11,
        ),
        decoration: BoxDecoration(
          color: selected ? colors.dustyRose : colors.cardSurface,
          borderRadius: BorderRadius.circular(25),
          border: Border.all(
            color: selected ? colors.dustyRose : colors.mutedTaupe,
          ),
        ),
        child: Text(
          title,
          style: styles.body.copyWith(
            fontSize: 12,
            color: selected ? colors.cardSurface : colors.inkCharcoal,
          ),
        ),
      ),
    );
  }

  Widget productCard(
    ProductModel product,
    MColors colors,
    MText styles,
  ) {
    final bool added = MyProducts.contains(product);

    return GestureDetector(
      onTap: () {
        openDetails(product);
      },
      child: Container(
        decoration: BoxDecoration(
          color: colors.cardSurface,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Stack(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(12),
                    ),
                    child: Image.network(
                      product.coverPictureUrl,
                      width: double.infinity,
                      height: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          width: double.infinity,
                          color: colors.mutedTaupe,
                          child: Icon(
                            Icons.image_outlined,
                            color: colors.slateNeutral,
                            size: 40,
                          ),
                        );
                      },
                    ),
                  ),
                  Positioned(
                    top: 8,
                    right: 8,
                    child: CircleAvatar(
                      radius: 17,
                      backgroundColor: colors.cardSurface,
                      child: Icon(
                        Icons.favorite_border,
                        color: colors.dustyRose,
                        size: 19,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.categories.join(', ').toUpperCase(),
                    style: styles.body.copyWith(
                      fontSize: 9,
                      color: colors.slateNeutral,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    product.name,
                    style: styles.subheading.copyWith(fontSize: 15),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    product.description,
                    style: styles.body.copyWith(
                      fontSize: 10,
                      color: colors.slateNeutral,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          '\$${product.price}',
                          style: styles.subheading.copyWith(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          if (added) {
                            deleteProduct(product);
                          } else {
                            addProduct(product);
                          }
                        },
                        child: Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            color: colors.dustyRose,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Icon(
                            added ? Icons.delete_outline : Icons.add,
                            color: colors.cardSurface,
                            size: 19,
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
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = MColors();
    final styles = MText();

    return Scaffold(
      backgroundColor: colors.canvasBase,
      appBar: AppBar(
        backgroundColor: colors.canvasBase,
        title: Row(
          children: [
            Icon(
              Icons.auto_awesome,
              color: colors.dustyRose,
              size: 20,
            ),
            const SizedBox(width: 8),
            Text(
              '𝓜𝓪𝓵𝓲𝓴𝓪',
              style: styles.brandWordmark.copyWith(fontSize: 24),
            ),
          ],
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
          CircleAvatar(
            radius: 17,
            backgroundColor: colors.inkCharcoal,
            child: Icon(
              Icons.person_outline,
              color: colors.cardSurface,
              size: 18,
            ),
          ),
          const SizedBox(width: 12),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(14),
            child: TextField(
              onChanged: (value) {
                setState(() {
                  search = value;
                });
              },
              style: styles.body,
              decoration: InputDecoration(
                hintText: 'Search bespoke accessories, jewelry...',
                hintStyle: styles.body.copyWith(
                  fontSize: 12,
                  color: colors.slateNeutral,
                ),
                prefixIcon: Icon(
                  Icons.search,
                  color: colors.slateNeutral,
                ),
                suffixIcon: Icon(
                  Icons.tune,
                  color: colors.inkCharcoal,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            child: Row(
              children: [
                filterButton(
                  'All Products',
                  !showMyProducts,
                  () {
                    setState(() {
                      showMyProducts = false;
                    });
                  },
                  colors,
                  styles,
                ),
                const SizedBox(width: 10),
                filterButton(
                  'My Products',
                  showMyProducts,
                  () {
                    setState(() {
                      showMyProducts = true;
                    });
                  },
                  colors,
                  styles,
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Expanded(
            child: FutureBuilder<List<ProductModel>>(
              future: productsFuture,
              builder: (context, snapshot) {
                if (!showMyProducts &&
                    snapshot.connectionState == ConnectionState.waiting) {
                  return Center(
                    child: CircularProgressIndicator(
                      color: colors.dustyRose,
                    ),
                  );
                }

                if (!showMyProducts && snapshot.hasError) {
                  return Center(
                    child: Text(
                      snapshot.error.toString(),
                      textAlign: TextAlign.center,
                      style: styles.body,
                    ),
                  );
                }

                final List<ProductModel> products = showMyProducts
                    ? MyProducts.products
                    : (snapshot.data ?? []);

                final filteredProducts = products.where((product) {
                  final matchesSearch = product.name
                      .toLowerCase()
                      .contains(search.toLowerCase());

                  final matchesCategory = widget.category == null ||
                      product.categories.any(
                        (category) =>
                            category.toLowerCase() ==
                            widget.category!.toLowerCase(),
                      );

                  return matchesSearch && matchesCategory;
                }).toList();

                if (filteredProducts.isEmpty) {
                  return Center(
                    child: Text(
                      showMyProducts
                          ? 'No added products yet'
                          : 'No products found',
                      style: styles.body,
                    ),
                  );
                }

                return GridView.builder(
                  padding: const EdgeInsets.all(14),
                  itemCount: filteredProducts.length,
                  gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 0.59,
                  ),
                  itemBuilder: (context, index) {
                    return productCard(
                      filteredProducts[index],
                      colors,
                      styles,
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: colors.cardSurface,
          borderRadius: const BorderRadius.vertical(
            top: Radius.circular(18),
          ),
        ),
        child: BottomNavigationBar(
          currentIndex: 2,
          type: BottomNavigationBarType.fixed,
          backgroundColor: colors.cardSurface,
          selectedItemColor: colors.dustyRose,
          unselectedItemColor: colors.slateNeutral,
          selectedLabelStyle: styles.body.copyWith(fontSize: 11),
          unselectedLabelStyle: styles.body.copyWith(fontSize: 11),
          onTap: (index) {
            if (index == 0 || index == 1) {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => Categories(),
                ),
              );
            }
          },
          items: const [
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
      ),
    );
  }
}
