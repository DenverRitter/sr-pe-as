import 'package:flutter/material.dart';
import '../database/app_database.dart';
class ServicesScreen extends StatelessWidget{
  const ServicesScreen({super.key});
  @override Widget build(BuildContext context)=>Scaffold(appBar:AppBar(title:const Text('Serviços')),
    body:FutureBuilder<List<Map<String,Object?>>>(future:AppDatabase.instance.services(),builder:(c,s){
      if(!s.hasData)return const Center(child:CircularProgressIndicator());
      if(s.data!.isEmpty)return const Center(child:Text('Nenhum serviço disponível.'));
      return ListView(padding:const EdgeInsets.all(12),children:s.data!.map((v)=>Card(child:ListTile(leading:const Icon(Icons.build_circle),title:Text(v['name'] as String),subtitle:Text(v['description'] as String)))).toList());
    }));
}
