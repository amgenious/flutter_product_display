// ignore_for_file: use_build_context_synchronously, depend_on_referenced_packages

import 'package:clothes/providers/clothe_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ClotheListScreen extends StatefulWidget {
  const ClotheListScreen({super.key});

  @override
  State<ClotheListScreen> createState() => _ClotheListScreenState();
}

class _ClotheListScreenState extends State<ClotheListScreen> {
  @override
  void initState(){
    super.initState();
    Future.microtask(() =>
    Provider.of<ClotheProvider>(context, listen: false).fetchClothes()
  );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Clothes Display"),
      ),
      body:Consumer<ClotheProvider>(
        builder:(context, ClotheProvider,_){
          if(ClotheProvider.isLoading){
            return Center(child: CircularProgressIndicator(),);
          }
          if(ClotheProvider.error != null){
            return Center(child: Text(ClotheProvider.error!),);
          }
          return GridView.builder(gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2),
          itemCount: ClotheProvider.clothe.length, 
          itemBuilder: (context,index){
            final clothe = ClotheProvider.clothe[index];
            return Container(
            padding: EdgeInsets.all(8),
            child: Column(
              children: [
                Image.network(clothe.thumbnail, height: 100),
                Text(clothe.title, textAlign: TextAlign.center,),
                Text("\GHS ${clothe.price}",style: TextStyle(color: Colors.green,fontWeight: FontWeight.bold),)
              ],
            ));
          });
      }
    ));
  }
}