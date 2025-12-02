import 'package:shopping_app/feature/home/domain/entities/categories_entity.dart';

class CategroiesResponseDto {
  int? id;
  String? name;
  String? slug;
  String? image;
  String? creationAt;
  String? updatedAt;

  CategroiesResponseDto({id, name, slug, image, creationAt, updatedAt});

  CategroiesResponseDto.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    slug = json['slug'];
    image = json['image'];
    creationAt = json['creationAt'];
    updatedAt = json['updatedAt'];
  }
  CategroiesEntity toEntity() => CategroiesEntity(
    id: id??0,
    name: name ??'',
    slug: slug??'',
    image: image??'',
  );
}
