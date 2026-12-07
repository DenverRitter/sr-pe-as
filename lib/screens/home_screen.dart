import 'package:flutter/material.dart';
import '../database/app_database.dart';
import 'login_screen.dart';
import 'services_screen.dart';
import 'vehicles_screen.dart';
import 'appointment_form_screen.dart';
import 'appointments_screen.dart';

class HomeScreen extends StatelessWidget {
  final Map<String,Object?> user;
  const HomeScreen({super.key,required this.user});
  bool get admin=>user['role']=='admin';
  @override Widget build(BuildContext context){
    final id=user['id'] as int; final first=(user['name'] as String).split(' ').first;
    return Scaffold(appBar:AppBar(title:const Text('S&R Auto'),actions:[IconButton(onPressed:()=>Navigator.pushAndRemoveUntil(context,MaterialPageRoute(builder:(_)=>const LoginScreen()),(_)=>false),icon:const Icon(Icons.logout))]),
      body:ListView(padding:const EdgeInsets.all(16),children:[
        Text('Olá, $first!',style:const TextStyle(fontSize:25,fontWeight:FontWeight.bold)),
        const Text('Central Automotiva Digital'),const SizedBox(height:16),
        _tile(context,Icons.build,'Serviços','Consultar catálogo',()=>Navigator.push(context,MaterialPageRoute(builder:(_)=>const ServicesScreen()))),
        if(!admin)...[
          _tile(context,Icons.directions_car,'Meus veículos','Cadastrar e consultar veículos',()=>Navigator.push(context,MaterialPageRoute(builder:(_)=>VehiclesScreen(userId:id)))),
          _tile(context,Icons.event_available,'Novo agendamento','Solicitar atendimento',()=>Navigator.push(context,MaterialPageRoute(builder:(_)=>AppointmentFormScreen(userId:id)))),
          _tile(context,Icons.calendar_month,'Meus agendamentos','Acompanhar solicitações',()=>Navigator.push(context,MaterialPageRoute(builder:(_)=>AppointmentsScreen(userId:id,isAdmin:false)))),
        ],
        if(admin)...[
          _tile(context,Icons.calendar_month,'Gerenciar agendamentos','Atualizar status',()=>Navigator.push(context,MaterialPageRoute(builder:(_)=>const AppointmentsScreen(isAdmin:true)))),
          _tile(context,Icons.people,'Clientes','Consultar clientes',()=>Navigator.push(context,MaterialPageRoute(builder:(_)=>const CustomersScreen()))),
          _tile(context,Icons.add_business,'Cadastrar serviço','Adicionar ao catálogo',()=>_addService(context)),
        ],
        const SizedBox(height:18),
        const Text('Silveira & Ritter – Peças e Auto Center • Nova Petrópolis - RS',textAlign:TextAlign.center,style:TextStyle(fontSize:12,color:Colors.black54)),
      ]));
  }
  Widget _tile(BuildContext c,IconData i,String t,String s,VoidCallback f)=>Card(child:ListTile(leading:Icon(i,color:const Color(0xFF1769AA)),title:Text(t),subtitle:Text(s),trailing:const Icon(Icons.chevron_right),onTap:f));
  Future<void> _addService(BuildContext c)async{
    final n=TextEditingController(),d=TextEditingController();
    final ok=await showDialog<bool>(context:c,builder:(x)=>AlertDialog(title:const Text('Novo serviço'),content:Column(mainAxisSize:MainAxisSize.min,children:[TextField(controller:n,decoration:const InputDecoration(labelText:'Nome')),TextField(controller:d,decoration:const InputDecoration(labelText:'Descrição'))]),actions:[TextButton(onPressed:()=>Navigator.pop(x,false),child:const Text('Cancelar')),FilledButton(onPressed:()=>Navigator.pop(x,true),child:const Text('Salvar'))]));
    if(ok==true&&n.text.trim().isNotEmpty&&d.text.trim().isNotEmpty){await AppDatabase.instance.addService(n.text,d.text);if(c.mounted)ScaffoldMessenger.of(c).showSnackBar(const SnackBar(content:Text('Serviço cadastrado.')));}
    n.dispose();d.dispose();
  }
}
class CustomersScreen extends StatelessWidget{
  const CustomersScreen({super.key});
  @override Widget build(BuildContext c)=>Scaffold(appBar:AppBar(title:const Text('Clientes')),body:FutureBuilder<List<Map<String,Object?>>>(future:AppDatabase.instance.customers(),builder:(c,s){
    if(!s.hasData)return const Center(child:CircularProgressIndicator());
    if(s.data!.isEmpty)return const Center(child:Text('Nenhum cliente cadastrado.'));
    return ListView(children:s.data!.map((u)=>Card(child:ListTile(leading:const Icon(Icons.person),title:Text(u['name'] as String),subtitle:Text(u['email'] as String)))).toList());
  }));
}
