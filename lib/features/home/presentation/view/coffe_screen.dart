import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:coffee_shop/features/home/data/data_source/remote/firebase/firebase_stream_impl.dart';
import 'package:coffee_shop/features/home/data/model/coffee_model.dart';
import 'package:coffee_shop/features/home/data/repo/coffee_repo_impl.dart';
import 'package:coffee_shop/features/home/domain/use_case/listen_to_coffee_stream_use_case.dart';
import 'package:coffee_shop/features/home/presentation/manager/coffee_cubit.dart';
import 'package:coffee_shop/features/home/presentation/view/widgets/add_coffee_dialog.dart';
import 'package:coffee_shop/features/home/presentation/view/widgets/background_image.dart';
import 'package:coffee_shop/features/home/presentation/view/widgets/coffee_card.dart';
import 'package:coffee_shop/features/home/presentation/view/widgets/coffee_list.dart';
import 'package:coffee_shop/features/home/presentation/view/widgets/search-field.dart';
import 'package:coffee_shop/features/home/presentation/view/widgets/text_form_field_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CoffeScreen extends StatefulWidget {
  const CoffeScreen({super.key});
  static const Color primaryColor=Color(0xff6f4e37);


  @override
  State<CoffeScreen> createState() => _CoffeScreenState();
}
class _CoffeScreenState extends State<CoffeScreen> {
  TextEditingController nameController=TextEditingController();
  TextEditingController categoryController=TextEditingController();
  TextEditingController priceController=TextEditingController();
  TextEditingController ratingController=TextEditingController();
  GlobalKey<FormState> formKey=GlobalKey<FormState>();
  @override
  void dispose() {
   nameController.dispose();
   categoryController.dispose();
   priceController.dispose();
   ratingController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
  create: (context) =>  CoffeeCubit(
      coffeeStreamUseCase: ListenToCoffeeStreamUseCase(
          repo: CoffeeRepoImpl(streamDataSource: FirebaseStreamImpl())))..listen(),
  child: Scaffold(
    floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.brown,
        foregroundColor: Colors.white,
      onPressed: () {
        showDialog(
          context: context,
          builder: (BuildContext context) {
            return AddCoffeeDialog(formKey: formKey, nameController: nameController, categoryController: categoryController, priceController: priceController, ratingController: ratingController);},);},

          child: Icon(Icons.add,size: 32,),
        ),
      body: Stack(
        children: [
          Positioned.fill(child: BackgroundImage(),

          ),
          Positioned.fill(child: Container(color: Colors.black.withValues(alpha: 0.4),)),
          SafeArea(child: Padding(padding:
          const EdgeInsets.symmetric(horizontal: 20),child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 25,),
              const Text('Good Morning',style: TextStyle(color: Colors.white70,fontSize: 16,),),
              const SizedBox(height: 8,),
              const Text('Find your perfect coffee',style: TextStyle(color: Colors.white,fontSize: 27,fontWeight: .bold),),
              const SizedBox(height: 25,),
              SearchField(),
              const SizedBox(height: 25,),
              const Text('Popular Coffee',style: TextStyle(color: Colors.white,fontSize: 21,fontWeight: .bold),),
              const SizedBox(height: 16,),
              Expanded(child: CoffeeList(),
              ),
            ],
          ),)),
        ],

      ),

    ),
);
  }
}




