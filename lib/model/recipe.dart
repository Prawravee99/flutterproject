import 'ingredient.dart';

class Recipe {
  String image;
  String title;
  String description;
  List<Ingredient> ingredients = [];

  Recipe(
    this.image,
    this.title,
    this.description,
    this.ingredients
  );

   static List <Recipe> samples = [
    Recipe('Jackfruit massaman curry' ,'assets/images/jackfruit-massaman-curry.jpg','asdasdsad',
    [
        Ingredient(name: 'Aubergines', quantity: 2, unit: 'fghgfh'),
        Ingredient(name: 'Jungle curry paste', quantity: 2, unit: 'tbsp'),
        Ingredient(name: 'Vegetable stock', quantity: 2, unit: 'cups'),
        Ingredient(name: 'Kaffir lime leaves', quantity: 3, unit: 'fghfgh'),
        Ingredient(name: 'Thai chilies', quantity: 2, unit: 'fghfgh'),
        Ingredient(name: 'Fish sauce', quantity: 1, unit: 'tbsp'),
        Ingredient(name: 'Thai basil', quantity: 1, unit: 'handful'),
      ],
    ),
    Recipe('Turkey Larb' ,'assets/images/turkeylarb.jpg','asdasdsad',
    [
        Ingredient(name: 'Ground turkey', quantity: 1, unit: 'lb'),
        Ingredient(name: 'Larb paste', quantity: 2, unit: 'tbsp'),
        Ingredient(name: 'Lime juice', quantity: 1, unit: 'tbsp'),
        Ingredient(name: 'Fish sauce', quantity: 1, unit: 'tbsp'),
        Ingredient(name: 'Mint leaves', quantity: 1, unit: 'handful'),
        Ingredient(name: 'Cilantro', quantity: 1, unit: 'handful'),
    ]),
    Recipe('Larb muang','assets/images/larbmuang.jpg','asdasdsad',
    [
        Ingredient(name: 'Ground pork', quantity: 1, unit: 'lb'),
        Ingredient(name: 'Larb paste', quantity: 2, unit: 'tbsp'),
        Ingredient(name: 'Lime juice', quantity: 1, unit: 'tbsp'),
        Ingredient(name: 'Fish sauce', quantity: 1, unit: 'tbsp'),
        Ingredient(name: 'Mint leaves', quantity: 1, unit: 'handful'),
        Ingredient(name: 'Cilantro', quantity: 1, unit: 'handful'),
    ]),
    Recipe('Pad Thai','assets/images/padthai.jpg','asdasdsad',
    [
        Ingredient(name: 'Rice noodles', quantity: 8, unit: 'oz'),
        Ingredient(name: 'Shrimp', quantity: 1, unit: 'lb'),
        Ingredient(name: 'Eggs', quantity: 2, unit: ''),
        Ingredient(name: 'Bean sprouts', quantity: 1, unit: 'cup'),
        Ingredient(name: 'Green onions', quantity: 2, unit: 'stalks'),
        Ingredient(name: 'Peanuts', quantity: 1, unit: 'handful'),
    ]),
  ];
}
 
 