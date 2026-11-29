import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:coffee_shop/features/home/domain/entity/cofffee_entity.dart';
import 'package:coffee_shop/features/home/domain/use_case/listen_to_coffee_stream_use_case.dart';
import 'package:meta/meta.dart';

import '../../../../core/result.dart';

part 'coffee_state.dart';

class CoffeeCubit extends Cubit<CoffeeState> {

  CoffeeCubit({required this._coffeeStreamUseCase}) : super(CoffeeInitial());
  final ListenToCoffeeStreamUseCase _coffeeStreamUseCase;
  StreamSubscription<Result<List<CoffeeEntity>>>? _streamSubscription;
  List<CoffeeEntity> allCoffee = [];

  void listen(){
    _streamSubscription=_coffeeStreamUseCase.call().listen((event){
      if(event is Success<List<CoffeeEntity>>){
        allCoffee=event.data;
        emit(CoffeeSuccess(data: event.data));

      }else if(event is Failure<List<CoffeeEntity>>){
        emit(CoffeeFailure(errMessage: event.errMessage));
      }
    });
  }
  void searchCoffee(String value) {
    List<CoffeeEntity> filteredCoffee = [];

    for (var item in allCoffee) {
      if (item.title!.toLowerCase().contains(value.toLowerCase())) {
        filteredCoffee.add(item);
      }
    }

    emit(CoffeeSuccess(data: filteredCoffee));
  }

  @override
  Future<void> close() {
   _streamSubscription?.cancel();
    return super.close();
  }

}
