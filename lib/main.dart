import 'package:flutter/material.dart';
import 'model/recipe.dart';
import 'model/recipe-detail.dart';

void main() {
  runApp(const RecipeApp());
}
 
class RecipeApp extends StatelessWidget {
  const RecipeApp({super.key});
 
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        appBarTheme: const AppBarTheme(
          centerTitle: true,
        ),
      ),
      home: const MyHomePage(title: 'Recipe Calculator'),
    );
  }
}
 
class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
 
  // This widget is the home page of your application. It is stateful, meaning
  // that it has a State object (defined below) that contains fields that affect
  // how it looks.
 
  // This class is the configuration for the state. It holds the values (in this
  // case the title) provided by the parent (in this case the App widget) and
  // used by the build method of the State. Fields in a Widget subclass are
  // always marked "final".
 
  final String title;
 
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}
 
class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: SafeArea(child: Container(
        child: ListView.builder(
          itemBuilder: (BuildContext context, int index) {
              return buildRecipeCard(Recipe.samples[index]);
          },
          
          itemCount: Recipe.samples.length
        ),
      )),
    );
  }
 
  Widget buildRecipeCard(Recipe recipe) {
    return GestureDetector(
  onTap: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => RecipeDetail(recipe: recipe),
      ),
    );
  },
  child: Card(
    child: Column(
      children: [
        Image.asset(recipe.title),
        Padding(
          padding: const EdgeInsets.all(8),
          child: Text(recipe.image),
        ),
      ],
    ),
  ),
);
  }
}
 
 