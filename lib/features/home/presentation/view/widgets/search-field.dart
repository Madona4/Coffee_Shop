import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../manager/coffee_cubit.dart';

class SearchField extends StatelessWidget {
  new({
    super.key,
  });
  TextEditingController searchController=TextEditingController();
  void search(String text){

  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.18),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withValues(alpha: 0.3)),

      ),
      child:  TextField(
        controller: searchController,
        onChanged: (value) {
          context.read<CoffeeCubit>().searchCoffee(value);
        },

        style: TextStyle(color: Colors.white),
        decoration: InputDecoration(
            hintText: 'Search coffee...',hintStyle: TextStyle(color:
        Colors.white70),
            icon: Icon(Icons.search,color: Colors.white,),
            border: InputBorder.none
        ),
      ),
    );
  }
}




