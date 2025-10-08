import 'package:flutter/material.dart';

class GradeScreen extends StatefulWidget {
  const GradeScreen({super.key});

  @override
  State<GradeScreen> createState() => _GradeScreenState();
}

class _GradeScreenState extends State<GradeScreen> {
  int? creditHour;
  String grade='';
  TextEditingController pointController=TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Grade Checker'),backgroundColor: Colors.blue,),
      body: Padding(padding: EdgeInsets.all(15),
      child: Column(
        children: [
          Text('Obtained Marks',style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
          TextFormField(
            controller: pointController,
            decoration: InputDecoration(border: OutlineInputBorder()),),
            Row(
              children: [
                Radio(value: 3, groupValue: creditHour, 
                      onChanged: (int ? val){
                        setState(() {
                          creditHour=val;
                        });
                      }),
                      Text('3 CH',style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold)),
                      SizedBox(width: 15,),
                 Radio(value: 4, groupValue: creditHour, 
                      onChanged: (int ? val){
                        setState(() {
                          creditHour=val;
                        });
                      }),
                      Text('4 CH',style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold)),


              ],
            ),
            ElevatedButton(onPressed: (){
              if(creditHour==null){
                return;
              }
              int points=int.parse(pointController.text);
              if(creditHour==3)
              {
                  if(points>47)
                     grade="A Grade";
                  else if(points > 38)
                  grade="B Grade";
                  else if(points>29)
                  grade="C Grade";
                  else if(points > 23)
                  grade="D Grade";
                  else 
                  grade="F Grade";
              }
             else if(creditHour==4)
              {
                  if(points>63)
                     grade="A Grade";
                  else if(points > 51)
                  grade="B Grade";
                  else if(points>39)
                  grade="C Grade";
                  else if(points > 31)
                  grade="D Grade";
                  else 
                  grade="F Grade";
              }
              setState(() {
                
              });

            }, child: Text('Check Grade',style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold))
            ),
            Text(grade,style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold))
        ],
      )

      
      
      ),
    );

  }
}