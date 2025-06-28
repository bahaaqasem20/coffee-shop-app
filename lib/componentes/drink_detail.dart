import 'package:coffee_app/componentes/model.dart';
import 'package:coffee_app/componentes/quantity_widget.dart';
import 'package:coffee_app/componentes/toggle_widget.dart';
import 'package:flutter/material.dart';

class DrinkDetail extends StatefulWidget {
  const DrinkDetail({super.key});

  @override
  State<DrinkDetail> createState() => _DrinkDetailState();
}

class _DrinkDetailState extends State<DrinkDetail> {
  final PageController _pageController = PageController(viewportFraction: 0.50);
  double _currentPage = 0;
  @override
  void initState() {
    _pageController.addListener(() {
      setState(() {
        _currentPage = _pageController.page ?? 1;
      });
    });
    super.initState();
  }

  int? selectedIndex;

  final drinks = DrinkModel.drinks;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xfff4f4f4),

      body: Stack(
        children: [
          Positioned(
            top: 80,
            left: 20,
            right: 20,

            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      drinks[_currentPage.round()].name,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                    Text(
                      drinks[_currentPage.round()].description,
                      style: TextStyle(
                        fontWeight: FontWeight.normal,
                        fontSize: 18,
                      ),
                    ),
                  ],
                ),
                Text(
                  "€ ${drinks[_currentPage.round()].price}",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                ),
              ],
            ),
          ),

          PageView.builder(
            scrollDirection: Axis.horizontal,
            controller: _pageController,
            itemCount: drinks.length,
            itemBuilder: (context, index) {
              final scale = 1 - (_currentPage - index).abs() * 1;
              final translateY = (_currentPage - index).abs() * 400;

              return Transform.translate(
                offset: Offset(translateY, 0),
                child: Transform.scale(
                  scale: scale.clamp(0.5, 1.0),
                  child: Column(
                    children: [
                      Stack(
                        children: [
                          Image.asset(
                            drinks[index].imagePath,
                            height: 880,
                            fit: BoxFit.contain,
                          ),
                          Positioned(
                            bottom: 240,
                            right: 0,
                            left: 0,
                            child: Container(
                              width: 70,
                              height: 20,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(100),
                                boxShadow: [
                                  BoxShadow(
                                    color: const Color.fromARGB(197, 0, 0, 0),
                                    blurRadius: 80,
                                    spreadRadius: 10,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          ),

          Positioned(
            bottom: 60,
            left: 0,
            right: 0,

            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: List.generate(4, (index) {
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedIndex = index;
                          });
                        },
                        child: CircleAvatar(
                          backgroundColor: selectedIndex == index
                              ? Colors.black
                              : Colors.white,
                          child: Icon(
                            Icons.align_horizontal_center_sharp,
                            color: selectedIndex == index
                                ? Colors.white
                                : Colors.black,
                          ),
                        ),
                      );
                    }),
                  ),
                  SizedBox(height: 40),
                  Row(
                    children: [
                      ToggleWidget(),
                      SizedBox(width: 20),
                      Expanded(child: QuantityWidget()),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
