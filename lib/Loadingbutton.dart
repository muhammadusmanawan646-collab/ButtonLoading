import 'package:flutter/material.dart';

class Loadingbutton extends StatefulWidget {
  const Loadingbutton({super.key});

  @override
  State<Loadingbutton> createState() => _LoadingbuttonState();
}

class _LoadingbuttonState extends State<Loadingbutton> {
  bool isLoading=false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:
      Center(
        child:
        isLoading?CircularProgressIndicator(backgroundColor: Colors.red,):
        FloatingActionButton(onPressed: (){
          if(isLoading==true)
            {
              isLoading=false;
            }
          else
            {
              isLoading=true;
            }
            setState(() {

            });

          Future.delayed(Duration(seconds: 5),(){
            isLoading=false;
            setState(() {

            });
          });
        },
        backgroundColor:
          isLoading==true?Colors.lightGreen:Colors.yellow,
        ),
      ),
    );
  }
}
