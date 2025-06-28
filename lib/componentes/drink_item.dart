import 'package:flutter/material.dart';

class DrinkItem extends StatelessWidget {
  const DrinkItem({
    super.key,
    required this.imagePath,
    required this.name,
    required this.description,
  });
  final String imagePath;
  final String name;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 30),
          child: Card(
            elevation: 3,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadiusGeometry.circular(12),
            ),
            color: Colors.white,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 3, vertical: 70),
              child: Row(),
            ),
          ),
        ),

        Positioned(
          top: -10,
          left: 20,
          bottom: 45,
          child: Stack(
            alignment: Alignment.bottomCenter,
            children: [
              Container(
                width: 70,
                height: 20,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(100),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.shade700,
                      blurRadius: 30,
                      spreadRadius: 2,
                    ),
                  ],
                ),
              ),

              Image.asset(imagePath, fit: BoxFit.contain),
              // Image.asset("assets/drinks/Ellipse 2.png"),
            ],
          ),
        ),

        Positioned(
          top: 60,
          bottom: 0,
          right: 110,

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: Colors.black,
                ),
              ),
              Text(
                description,
                style: TextStyle(
                  fontWeight: FontWeight.normal,
                  fontSize: 16,
                  color: Colors.black,
                ),
              ),
            ],
          ),
        ),

        Positioned(
          top: 70,
          bottom: -12,
          right: 30,
          child: CircleAvatar(
            backgroundColor: Color(0xfff4f4f4),
            child: Icon(Icons.arrow_forward, color: Colors.black, size: 22),
          ),
        ),
      ],
    );
  }
}
