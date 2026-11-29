import 'package:coffee_shop/features/home/presentation/manager/coffee_cubit.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'coffee_card.dart';

class CoffeeList extends StatelessWidget {
  const new({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CoffeeCubit, CoffeeState>(
  builder: (context, state) {
    if(state is CoffeeSuccess){
      return GridView.builder(
        physics: const BouncingScrollPhysics(),
        itemCount: state.data.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2,crossAxisSpacing: 14,mainAxisSpacing: 14,childAspectRatio: 0.78),
        itemBuilder: (context,index){
          return CoffeeCard(
            id:state.data[index].id??'',
            name:state.data[index].title??'No Title',
            price:state.data[index].price??0,
            category:state.data[index].category??'No Category',
            rating:state.data[index].rating??0,
            icon:Icons.coffee_maker,

          );
        },
      );


    }else if (state is CoffeeFailure){
      return Center(child: Text(state.errMessage));

    }
    else{
      return Center(child: CircularProgressIndicator(color: Colors.white,),);
    }

  },
);
  }
}
