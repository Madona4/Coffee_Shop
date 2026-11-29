import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:coffee_shop/features/home/presentation/view/widgets/text_form_field_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../data/model/coffee_model.dart';

class AddCoffeeDialog extends StatelessWidget {
  const new({
    super.key,
    required this.formKey,
    required this.nameController,
    required this.categoryController,
    required this.priceController,
    required this.ratingController,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController nameController;
  final TextEditingController categoryController;
  final TextEditingController priceController;
  final TextEditingController ratingController;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(


      title: Column(
        children: [
          const Row(
            mainAxisAlignment: .center,
            children: [
              Center(child: Icon(Icons.coffee,color:  Color(0xff6f4e37),size: 40,)),
              SizedBox(height: 4,),

            ],
          ),
          Text('Add New Coffee ',style: TextStyle(fontSize: 24,fontWeight: .bold,color: Colors.black),),
          SizedBox(height: 5,),
          Text('Enter the product details',style: TextStyle(color: Colors.brown.shade400,fontSize: 18),)
        ],
      ),
      content: Form(
        key: formKey,
        child: Column(
          mainAxisSize: .min,
          children: [
            TextFormFieldWidget( controller: nameController, hintText: 'Coffee Name', icon: Icons.coffee,),
            SizedBox(height: 8,),
            TextFormFieldWidget(controller: categoryController, hintText: 'Category', icon:Icons.sell ),
            SizedBox(height: 8,),
            TextFormFieldWidget(controller:priceController, hintText:'Price', icon:Icons.attach_money ),
            SizedBox(height: 8,),
            TextFormFieldWidget(controller:ratingController , hintText: 'Rating (e.g.4.8)', icon: Icons.star),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          style: ElevatedButton.styleFrom(

            backgroundColor: Colors.brown.shade100,
            side:  BorderSide(
              color: Colors.brown.shade100 ,
              width: 2.0,

            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child:  Text('Cancel',style: TextStyle(color: Colors.brown.shade700,fontSize: 23),),
        ),
        SizedBox(width: 10,),
        ElevatedButton(
          onPressed: () {
            if(formKey.currentState!.validate()){
              final coffee=CoffeeModel(

                title:nameController.text,
                category:categoryController.text,
                price:double.parse(priceController.text),
                rating: double.parse(ratingController.text),

              );
              FirebaseFirestore.instance.collection('coffee').add(coffee.toJson());
              nameController.clear();
              priceController.clear();
              categoryController.clear();
              ratingController.clear();
              Navigator.of(context).pop();
            }
          },
          style: ElevatedButton.styleFrom(

            backgroundColor: Colors.brown,
            side: const BorderSide(
              color: Color(0xff6f4e37),
              width: 2.0,

            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),

          child: const Text('+ Add',style: TextStyle(color: Colors.white,fontSize: 20,),),

        ),],);
  }
}
