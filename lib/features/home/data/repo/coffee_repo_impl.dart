import 'dart:async';

import 'package:coffee_shop/core/result.dart';
import 'package:coffee_shop/features/home/data/data_source/remote/firebase/firebase_stream_data_source.dart';
import 'package:coffee_shop/features/home/domain/entity/cofffee_entity.dart';
import 'package:coffee_shop/features/home/domain/repo/coffee_repo.dart';

class CoffeeRepoImpl  implements CoffeeRepo{
 final FirebaseStreamDataSource _streamDataSource;
 CoffeeRepoImpl({ required this._streamDataSource});
  @override
  Stream<Result<List<CoffeeEntity>>> listenToAllCoffees() {
    return _streamDataSource.listenToCoffee().transform(
      StreamTransformer.fromHandlers(
        handleData: (data,sink){

          sink.add(Success(data: data.map((item)=>item.toEntity()).toList()));
        },
        handleError: (error,stackTrace,sink) => sink.add(Failure(errMessage: error.toString())),
      )
    );


  }
}