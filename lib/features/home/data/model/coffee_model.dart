import 'package:coffee_shop/features/home/domain/entity/cofffee_entity.dart';

class CoffeeModel {
  final String ?title;
  final String ?category;
  final double ?price;
  final double ?rating;
  final String?id;
  CoffeeModel({ this.title, this.category, this.price, this.rating, this.id});
  factory CoffeeModel.fromJson(Map<String,dynamic>json,String id){
    return CoffeeModel(
      id:id,
      title:json['title'],
      category: json['category'],
      price: json['price'],
      rating: json['rating'],


    );
  }
  Map<String,dynamic>toJson(){
    return{
      'title':title,
      'price':price,
      'rating':rating,
      'category':category

    };

  }
  factory CoffeeModel.fromEntity(CoffeeEntity e){
    return CoffeeModel(id:e.id,title:e.title,category:e.category,price:e.price,rating:e.rating);

  }
  CoffeeEntity toEntity(){
    return CoffeeEntity(
      id:id,
      title: title,
      category: category,
      price: price,
      rating: rating,


    );
  }







}