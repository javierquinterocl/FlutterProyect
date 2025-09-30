import 'package:flutter/material.dart';

class CustomImg extends StatelessWidget {
  final String url;
  final double? width;
  final double? height;
  const CustomImg({super.key, required this.url,  this.height = 100,  this.width = 100});
  

  @override
  Widget build(BuildContext context) {
    return FadeInImage.assetNetwork(
     placeholder: 'assets/images/Load.gif',
     image: url,
     width: width,
     fit: BoxFit.cover,
     fadeInDuration: Duration(milliseconds: 600) ,
    ) ;
  }
}




class Infiniy extends StatefulWidget {
  const Infiniy({super.key});

  @override
  State<Infiniy> createState() => _InfiniyState();
}

// https://picsum.photos/id/3/1080/1920

class _InfiniyState extends State<Infiniy> {
  List<int> imagesid= [1,2,3,4,5];
  @override
  Widget build(BuildContext context) {

    final screen = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Colors.black,
      body: MediaQuery.removePadding(context: context, removeTop: true, removeBottom: true,
      child: ListView.builder(
        itemCount: imagesid.length,
        itemBuilder: (context, index) {
          return SizedBox(
            width: screen.width,
            height: 300,
            child: CustomImg(url: 'https://picsum.photos/id/${imagesid[index]}/1080/1920', width: screen.width, height: 300,)
          
          );
        },),
        )

    );
  }
}