import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:coffee_shop/features/home/data/data_source/remote/firebase/firebase_stream_data_source.dart';
import 'package:coffee_shop/features/home/data/model/coffee_model.dart';

class FirebaseStreamImpl implements FirebaseStreamDataSource{
  @override
  Stream<List<CoffeeModel>> listenToCoffee() {


    return FirebaseFirestore.instance
        .collection('coffee')
        .snapshots()
        .map((data) => data.docs
        .map((doc) => CoffeeModel.fromJson(
       doc.data(),doc.id
    ))
        .toList());



  }

}