class DrinkModel {
  final String imagePath;
  final String name;
  final String description;
  final double price;

  DrinkModel({
    required this.imagePath,
    required this.name,
    required this.description,
    required this.price,
  });

  static List<DrinkModel> drinks = [
    DrinkModel(
      imagePath: "assets/drinks/Chocolate.png",
      name: "Chocolate Coffee",
      description: "20 Flavors of cups",
      price: 6.2,
    ),

    DrinkModel(
      imagePath: "assets/drinks/Banana.png",
      name: "Banana Drink",
      description: "11 Flavors of cups",
      price: 4.5,
    ),

    DrinkModel(
      imagePath: "assets/drinks/Brownie Island.png",
      name: "Brownie Island",
      description: "12 Flavors of cups",
      price: 5.2,
    ),

    DrinkModel(
      imagePath: "assets/drinks/Strawberry.png",
      name: "Strawberry Drink",
      description: "18 Flavors of cups",
      price: 9.9,
    ),

    DrinkModel(
      imagePath: "assets/drinks/Brownie Island.png",
      name: "Brownie Island",
      description: "12 Flavors of cups",
      price: 5.2,
    ),

    DrinkModel(
      imagePath: "assets/drinks/Salted Caramel.png",
      name: "Salted Caramel",
      description: "12 Flavors of cups",
      price: 5.2,
    ),

    DrinkModel(
      imagePath: "assets/drinks/Banana.png",
      name: "Banana drink",
      description: "12 Flavors of cups",
      price: 5.2,
    ),
  ];
}
