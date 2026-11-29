import 'package:coffee_shop/features/home/domain/entity/cofffee_entity.dart';

import '../../../../core/result.dart';

abstract class CoffeeRepo {
  Stream<Result<List<CoffeeEntity>>>listenToAllCoffees();

}