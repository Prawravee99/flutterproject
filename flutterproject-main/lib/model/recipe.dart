class Recipe {
  String imgLabel;
  String imgUrl;
 
  Recipe(this.imgLabel, this.imgUrl);
 
  static List<Recipe> samples = [
    Recipe('Jackfruit massaman curry' ,'assets/images/jackfruit-massaman-curry.jpg'),
    Recipe('Turkey Larb' ,'assets/images/turkeylarb.jpg'),
    Recipe('Larb muang','assets/images/larbmuang.jpg'),
    Recipe('Pad Thai','assets/images/padthai.jpg'),
  ];
}
 