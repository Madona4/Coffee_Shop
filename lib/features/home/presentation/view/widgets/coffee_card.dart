import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class CoffeeCard extends StatelessWidget {
  final String name;
  final double price;
  final String category;
  final double rating;
  final IconData icon;
  final String id;


  const CoffeeCard({
    super.key,

    required this.name,
    required this.price,
    required this.category,
    required this.rating,
    required this.icon, required this.id,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(22),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(
            color: Colors.white.withValues(alpha: 0.7),
            width: 1.2,
          ),

        ),
        child: Column(
          crossAxisAlignment: .start,
          children: [

            Align(
              alignment: Alignment.topRight,
                child: GestureDetector(
                  onTap: (){
                    FirebaseFirestore.instance.collection('coffee').doc(id).delete();



                  },
                    child: Icon(Icons.delete_outline_rounded,color: Colors.red,))),
            Expanded(child: Center(
              child: Container(
                width: 75,
                height: 75,
                decoration: BoxDecoration(
                  color: const Color(0xffe9d8c8),
                  borderRadius: BorderRadius.circular(22),
                  
                ),
                child: Icon(icon,size: 42,color: const Color(0xff6f4e37),),
              ),
            )
                
            ),
            const SizedBox(height: 10,),
            Text(
              name,
              maxLines: 1,
                overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 17,
                fontWeight: .bold,
                color: Color(0xff302017),


              ),

            ),
            const SizedBox(height: 5,),
            Text(
              category,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style:  TextStyle(
                fontSize: 12,
                fontWeight: .bold,
                color: Colors.brown.shade400,


              ),

            ),
            const SizedBox(height: 5,),
            Row(
              children: [
                Text(
                  '${price .toString()} EGP' ,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style:  TextStyle(
                    fontSize: 12,
                    fontWeight: .bold,
                    color: Colors.brown,


                  ),

                ),
                SizedBox(width: 90,),

                const Icon(Icons.star,color: Colors.orange,size: 16,),
                const SizedBox(width: 3,),
                Text(
                  rating.toString(),
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: .bold,
                  ),
                )

              ],
            )


          ],
        ),

      ),


    );
  }
}