import 'package:flutter/material.dart';
import 'package:shared_pref_app/feature/home/data/shared_pref.dart/shared_pref.dart';
import 'package:shared_pref_app/feature/home/presentation/widget/Text_feild_widget.dart';
import 'package:shared_pref_app/feature/home/presentation/widget/button_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    TextEditingController namecontroler = TextEditingController();
    TextEditingController agecontroler = TextEditingController();
    GlobalKey<FormState> formKey = GlobalKey<FormState>();
    String? name;
    int? age;
    @override
    void dispose(){
      namecontroler.dispose();
      agecontroler.dispose();
      super.dispose();
    }
    return Scaffold(
      backgroundColor: Colors.white,
     body: Padding(
       padding: const EdgeInsets.all(8.0),
       child: Form(
        key: formKey,
         child: ListView(
          children: [
           const SizedBox(height: 300,),
            TextFeildWidget(controller: namecontroler, text: 'Name', mess: 'Name is required',),
            const SizedBox(height: 10,),
            TextFeildWidget(controller: agecontroler, text: 'Age', mess: 'Age is required',),
            const SizedBox(height: 10,),
            ElevatedButtonWidget(text: "Save",
             onPressed: () { 
              if(formKey.currentState!.validate()){ }
              
              SharedPref.saveString("name", namecontroler.text);
              SharedPref.saveInt("age", int.parse(agecontroler.text));
              
              setState(() {  });
              },),
            const SizedBox(height: 10,),
            ElevatedButtonWidget(text: "Get",
             onPressed: () async{ 
              name = await SharedPref.getString("name");
              age = await SharedPref.getInt("age");
              setState(() { });
               showModalBottomSheet(context: context, builder: (context){
              return Card(
                child: Padding(
                  padding: const EdgeInsets.all(200),
                  child: Column(children: [
                  Text("Name: ${name ?? ""}"),
                  Text("Age: ${age?.toString() ?? ""} "),
                                ],),
                ),);
              });
              },),
              
            const SizedBox(height: 10,),
            ElevatedButtonWidget(text: "delete",
             onPressed: () { SharedPref.removeData("name");
             SharedPref.removeData("age"); 
             setState(() { });
             },),

            Text("Name: ${name ?? ""}"),
            Text("Age: ${age?.toString() ?? ""} "),
            ]
          
         ),
       ),
     ),
    );
  }
}