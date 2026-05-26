import 'package:flutter/material.dart';
import 'package:mypetshop/Models/category_model.dart';
import 'package:mypetshop/Models/item_model.dart';
import 'package:mypetshop/User/Widgets/banner.dart';
import 'package:mypetshop/User/Widgets/shop_items.dart';

class AppHomeScreen extends StatefulWidget {
  const AppHomeScreen({super.key});

  @override
  State<AppHomeScreen> createState() => _AppHomeScreenState();
}

class _AppHomeScreenState extends State<AppHomeScreen> {
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 10),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Image.asset(
                    'assets/images/shoplogo.png',
                    height: 50,
                    width: 50,
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: SizedBox(
                      height: 30,
                      child: SearchBar(
                        hintText: 'Search...',
                        leading: Icon(Icons.search, size: 20),
                        onChanged: (value) {},
                        padding: WidgetStatePropertyAll(
                          EdgeInsets.symmetric(horizontal: 10),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 10),

                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Icon(Icons.shopping_cart_outlined, size: 30),
                      Positioned(
                        right: -3,
                        top: -5,

                        child: Container(
                          padding: EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            color: Colors.redAccent,
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: Text(
                              '3',
                              style: TextStyle(
                                color: const Color.fromARGB(255, 239, 231, 231),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 10),
            MyBanner(),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 18),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Available items',
                    style: TextStyle(
                      fontSize: 16,
                      letterSpacing: 0,
                      color: const Color.fromARGB(255, 17, 16, 16),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Text(
                    'See All',
                    style: TextStyle(
                      fontSize: 16,
                      letterSpacing: 0,
                      color: Colors.black12,
                    ),
                  ),
                ],
              ),
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(
                  category.length,
                  (index) => InkWell(
                    child: Column(
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 25),
                          child: CircleAvatar(
                            radius: 45,
                            backgroundColor: category[index].fbackgroundcolor1,
                            backgroundImage: AssetImage(category[index].image),
                          ),
                        ),
                        SizedBox(height: 10),
                        Text(category[index].name),
                      ],
                    ),
                  ),
                ),
              ),
            ),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 18),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Shop For You',
                    style: TextStyle(
                      fontSize: 16,
                      letterSpacing: 0,
                      color: const Color.fromARGB(255, 17, 16, 16),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Text(
                    'See All',
                    style: TextStyle(
                      fontSize: 16,
                      letterSpacing: 0,
                      color: Colors.black12,
                    ),
                  ),
                ],
              ),
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: List.generate(petShop.length, (index) {
                  final petItem = petShop[index];
                  return Padding(
                    padding: index == 0
                        ? EdgeInsets.symmetric(horizontal: 20)
                        : EdgeInsets.only(right: 20),
                    child: InkWell(
                      onTap: () {},
                      child: ShopItems(petItem: petItem, size: size),
                    ),
                  );
                }),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
