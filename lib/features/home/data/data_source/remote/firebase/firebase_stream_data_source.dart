import 'package:coffee_shop/features/home/data/model/coffee_model.dart';

abstract class FirebaseStreamDataSource {
  Stream<List<CoffeeModel>>listenToCoffee();
  
}