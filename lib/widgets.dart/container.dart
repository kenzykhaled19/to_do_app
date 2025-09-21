import 'package:flutter/material.dart';

class box extends StatelessWidget {
   String? title;
   bool? isChecked;
   Function myfunc;
   int index;
   Function remove;
   
   

   box({super.key ,required this.remove, required this.index,required this.title,required this.myfunc, required this.isChecked});

  @override
  Widget build(BuildContext context) {

   return GestureDetector(
    onTap: (){myfunc(index)

    ;} ,
     child: Center(
       child: FractionallySizedBox(
        widthFactor: 0.9,
         child: Container(
           decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),  color:  Color.fromRGBO(24, 18, 59, 0.2),),
          
            margin: EdgeInsets.only(top: 20),
            padding: EdgeInsets.all(21),
            
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(title!,style: TextStyle(fontSize: 20,color: isChecked==true? Colors.black: Colors.white,fontWeight: FontWeight.bold , 
                decoration: isChecked==true? TextDecoration.lineThrough : TextDecoration.none ,
                decorationColor: const Color.fromARGB(255, 16, 15, 15)
                
                ),),
               
               
               
               
               Row(children: [
                Icon(isChecked==false? Icons.close :Icons.check ,color: isChecked==true? Colors.green :Colors.red,)  , 
                IconButton(onPressed: (){remove(index);}, icon: Icon(Icons.delete_forever),
                iconSize: 27, color: const Color.fromARGB(255, 237, 149, 149),
                )
               ],)
                
                
              
               
              ],
            ),
          ),
       ),
     ),
   );
  }
}