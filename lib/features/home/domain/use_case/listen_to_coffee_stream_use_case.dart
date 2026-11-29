import 'package:coffee_shop/features/home/domain/entity/cofffee_entity.dart';

import '../../../../core/result.dart';
import '../repo/coffee_repo.dart';

class ListenToCoffeeStreamUseCase {
  //هيستقبل الريبو
  final CoffeeRepo _repo;
  ListenToCoffeeStreamUseCase({ required this._repo});
  Stream<Result<List<CoffeeEntity>>> call(){
    return _repo.listenToAllCoffees();
  }



}