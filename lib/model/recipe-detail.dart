import 'package:flutter/material.dart';
import 'package:receipes/model/recipe.dart';


class RecipeDetail extends StatefulWidget {
  final Recipe recipe;
   int _sliderVal = 1;

  RecipeDetail({super.key, required this.recipe});

  @override
  State<RecipeDetail> createState() => _RecipeDetailState();
}

class _RecipeDetailState extends State<RecipeDetail> {
  int sliderVal = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.recipe.image)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset(widget.recipe.title),
            Text( widget.recipe.description),
            Expanded(
              child: ListView.builder(
              itemCount: widget.recipe.ingredients.length,
              itemBuilder: (context, index) {
                final ingredient = widget.recipe.ingredients[index];
                final adjustedQuantity =ingredient.quantity * sliderVal;
                return Text(
                  '${adjustedQuantity} ${ingredient.unit} ${ingredient.name}',
                );
              },
            ),
          ),
          
          Slider(
            min: 1,
            max: 10,
            divisions: 10,
            label: '$sliderVal servings',
            value: sliderVal.toDouble(),
            onChanged: (value) {
              setState(() {
                sliderVal = value.round();
              });
            },
          ),
        ],
      ),
    ));
  }
}
