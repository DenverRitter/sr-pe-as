import 'package:flutter/material.dart';
import '../database/app_database.dart';
class VehiclesScreen extends StatefulWidget{
  final int userId; const VehiclesScreen({super.key,required this.userId});
  @override State<VehiclesScreen> createState()=>_VehiclesScreenState();
}
class _VehiclesScreenState extends State<VehiclesScreen>{
  late Future<List<Map<String,Object?>>> future;
  @override void initState(){super.initState();load();}
  void load()=>future=AppDatabase.instance.vehicles(widget.userId);
  Future<void> add()async{
    final p=TextEditingController(),m=TextEditingController(),y=TextEditingController();
    final ok=await showDialog<bool>(context:context,builder:(c)=>AlertDialog(title:const Text('Cadastrar veículo'),content:Column(mainAxisSize:MainAxisSize.min,children:[TextField(controller:p,decoration:const InputDecoration(labelText:'Placa')),TextField(controller:m,decoration:const InputDecoration(labelText:'Modelo')),TextField(controller:y,keyboardType:TextInputType.number,decoration:const InputDecoration(labelText:'Ano'))]),actions:[TextButton(onPressed:()=>Navigator.pop(c,false),child:const Text('Cancelar')),FilledButton(onPressed:()=>Navigator.pop(c,true),child:const Text('Salvar'))]));
    if(ok==true&&p.text.trim().isNotEmpty&&m.text.trim().isNotEmpty){try{await AppDatabase.instance.addVehicle(widget.userId,p.text,m.text,int.tryParse(y.text));if(mounted)setState(load);}catch(_){if(mounted)ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('Placa já cadastrada ou dados inválidos.')));}}
    p.dispose();m.dispose();y.dispose();
  }
  @override Widget build(BuildContext c)=>Scaffold(appBar:AppBar(title:const Text('Meus veículos')),floatingActionButton:FloatingActionButton.extended(onPressed:add,icon:const Icon(Icons.add),label:const Text('Adicionar')),body:FutureBuilder<List<Map<String,Object?>>>(future:future,builder:(c,s){
    if(!s.hasData)return const Center(child:CircularProgressIndicator());
    if(s.data!.isEmpty)return const Center(child:Text('Cadastre seu primeiro veículo.'));
    return ListView(children:s.data!.map((v)=>Card(child:ListTile(leading:const Icon(Icons.directions_car),title:Text(v['model'] as String),subtitle:Text('${v['plate']} • ${v['year']??'Ano não informado'}')))).toList());
  }));
}
