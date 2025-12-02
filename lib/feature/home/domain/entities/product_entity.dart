import 'package:shopping_app/feature/home/domain/entities/categories_entity.dart';

class ProductsEntity {
  int  id;
  String  title;
  String  slug;
  int  price;
  String  description;
  CategroiesEntity  category;
  List<String>  images;

  ProductsEntity(
      {
      this.id=0,
      this.title='',
      this.slug='',
      this.price=0,
      this.description='',
      this.category=const CategroiesEntity(),
      this.images=const [],
      });
}

