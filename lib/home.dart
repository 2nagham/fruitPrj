import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fruit/colors.dart';
import 'package:fruit/model.dart';
import 'package:fruit/product_item.dart';

class Home extends StatefulWidget {
  const Home({super.key});
  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  List<String> items = [
    'assets/banners/slider1.png',
    'assets/banners/slider2.png',
    'assets/banners/slider3.png',
  ];
  List<CategoryModel> category = [
    CategoryModel(name: 'Fruits', image: 'assets/categories/fruits.png'),
    CategoryModel(name: 'Milk & Egg', image: 'assets/categories/egg.png'),
    CategoryModel(name: 'Beverages', image: 'assets/categories/baverages.png'),
    CategoryModel(name: 'Laundry', image: 'assets/categories/laundry.png'),
    CategoryModel(
      name: 'Vegetables',
      image: 'assets/categories/vegetables.png',
    ),
  ];
  List<ProductModel> product = [
    ProductModel(
      name: 'Banana',
      image: 'assets/fruits/banana.png',
      price: '3.99',
      rate: '4',
      rateCount: '287',
    ),
    ProductModel(
      name: 'Orange',
      image: 'assets/fruits/orange.png',
      price: '2.99',
      rate: '4',
      rateCount: '287',
    ),
    ProductModel(
      name: 'Papper',
      image: 'assets/fruits/papper.png',
      price: '1.99',
      rate: '4',
      rateCount: '287',
    ),
    ProductModel(
      name: 'Egg',
      image: 'assets/categories/egg.png',
      price: '0.99',
      rate: '4',
      rateCount: '287',
    ),
  ];
  List<ProductModel> basketList = [];
  void toggleSelection(ProductModel product) {
    setState(() {
      if (basketList.contains(product)) {
        basketList.remove(product);
      } else {
        basketList.add(product);
      }
    });
  }
  bool isSelected(ProductModel product) => basketList.contains(product);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const SizedBox.shrink(),
        leadingWidth: 0,
        title: Row(
          children: [
            SvgPicture.asset('assets/icons/motor.svg'),
            const SizedBox(width: 10),
            const Text('61 Hopper street..', style: TextStyle(fontSize: 19)),
            const SizedBox(width: 10),
            const Icon(Icons.keyboard_arrow_down_rounded, size: 34),
            const Spacer(),
            InkWell(
              onTap: () {},
              child: SvgPicture.asset('assets/icons/basket.svg'),
            ),
          ],
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Banner
              CarouselSlider.builder(
                itemCount: items.length,
                itemBuilder: (context, index, _) =>
                    Image.asset(items[index], fit: BoxFit.cover),
                options: CarouselOptions(
                  height: 200,
                  viewportFraction: 0.8,
                  autoPlay: true,
                  autoPlayInterval: const Duration(seconds: 3),
                  autoPlayAnimationDuration: const Duration(seconds: 3),
                  enlargeCenterPage: true,
                  autoPlayCurve: Curves.fastOutSlowIn,
                ),
              ),
             // Categories
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: List.generate(category.length, (index) {
                    return Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              color: Colors.grey.shade200,
                              shape: BoxShape.circle,
                            ),
                            width: 70,
                            height: 70,
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Image.asset(category[index].image),
                            ),
                          ),
                          const SizedBox(height: 15),
                          Text(
                            category[index].name,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    );
                  }),
                ),
              ),

              const SizedBox(height: 20),

              // Title
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Fruits',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),
                    GestureDetector(
                      onTap: () {},
                      child: Text(
                        'See all',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 17,
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 10),

              // Products
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10.0),
                  child: Row(
                    children: List.generate(product.length, (index) {
                      final item = product[index];
                      final selected = isSelected(item);
                      return Container(
                        margin: const EdgeInsets.only(right: 10),
                        decoration: BoxDecoration(
                          border: selected
                              ? Border.all(color: AppColors.primary, width: 2)
                              : null,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: ProductItem(
                          name: item.name,
                          image: item.image,
                          rate: item.rate,
                          rateCount: item.rateCount,
                          price: item.price,
                          onTap: () => toggleSelection(item),
                          icon: selected ? Icon(Icons.close) : Icon(Icons.add),
                        ),
                      );
                    }),
                  ),
                ),
              ),

              const SizedBox(height: 3),

              // Basket widget
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 13.0,
                  vertical: 10.0,
                ),
                child: Container(
                  width: double.infinity,
                  height: 40,
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(7),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: Row(
                      children: [
                        SizedBox(
                          width: 100,
                          height: 40,
                          child: basketList.isEmpty? Center(child: Text('Empty',style: TextStyle(color: Colors.white),),)
                              : ListView.builder(
                                  scrollDirection: Axis.horizontal,
                                  itemCount: basketList.length,
                                  itemBuilder: (context, index) {
                                    return Padding(
                                      padding: const EdgeInsets.only(left: 2.0),
                                      child: Container(
                                        width: 130,
                                        height: 130,
                                        decoration: const BoxDecoration(
                                          color: Colors.white,
                                          shape: BoxShape.circle,
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: Image.asset(
                                            basketList[index].image,
                                          ),
                                        ),
                                      ),
                                    );
                                  },
                                ),
                        ),
                        const Spacer(),
                        const SizedBox(width: 10),
                        const Text(
                          'View Basket',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Badge(
                          backgroundColor: Colors.red,
                          label: Text(
                            basketList.length.toString(),
                            style: TextStyle(fontSize: 13),
                          ),
                          largeSize: 13,
                          child: SvgPicture.asset(
                            'assets/icons/basket.svg',
                            colorFilter: ColorFilter.mode(
                              Colors.white,
                              BlendMode.srcIn,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
          type: BottomNavigationBarType.fixed, // 👈 هذا هو السطر المهم
          items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: 'Favourite',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
          BottomNavigationBarItem(icon: Icon(Icons.menu), label: 'Menu'),
        ],
        selectedItemColor: AppColors.primary,
        unselectedItemColor: Colors.black,
        currentIndex: 0, // يمكنك تغييره لاحقًا حسب الصفحة
        onTap: (index) {
          // أضف التنقل إذا احتجت
        },
      ),
    );
  }
}
