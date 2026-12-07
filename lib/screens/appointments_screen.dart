import 'package:flutter/material.dart';
import '../database/app_database.dart';
class AppointmentsScreen extends StatefulWidget{
  final int? userId; final bool isAdmin;
  const AppointmentsScreen({super.key,this.userId,required this.isAdmin});
  @override State<AppointmentsScreen> createState()=>_AppointmentsScreenState();
}
class _AppointmentsScreenState extends State<AppointmentsScreen>{
  late Future<List<Map<String,Object?>>> future;
  @override void initState(){super.initState();load();}
  void load()=>future=AppDatabase.instance.appointments(userId:widget.userId);
  Future<void> change(int id,String value)async{await AppDatabase.instance.updateAppointmentStatus(id,value);if(mounted)setState(load);}
  @override Widget build(BuildContext c)=>Scaffold(appBar:AppBar(title:Text(widget.isAdmin?'Gerenciar agendamentos':'Meus agendamentos')),body:FutureBuilder<List<Map<String,Object?>>>(future:future,builder:(c,s){
    if(!s.hasData)return const Center(child:CircularProgressIndicator());
    if(s.data!.isEmpty)return const Center(child:Text('Nenhum agendamento encontrado.'));
    return ListView.builder(padding:const EdgeInsets.all(12),itemCount:s.data!.length,itemBuilder:(c,i){
      final a=s.data![i];final d=DateTime.tryParse(a['scheduled_at'] as String);
      final dt=d==null?'Data indisponível':'${d.day.toString().padLeft(2,'0')}/${d.month.toString().padLeft(2,'0')}/${d.year} ${d.hour.toString().padLeft(2,'0')}:${d.minute.toString().padLeft(2,'0')}';
      return Card(child:Padding(padding:const EdgeInsets.all(12),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
        Text(a['service_name'] as String,style:const TextStyle(fontSize:16,fontWeight:FontWeight.bold)),
        if(widget.isAdmin)Text('Cliente: ${a['customer_name']}'),
        Text('Veículo: ${a['vehicle_model']} • ${a['plate']}'),Text('Data: $dt'),Text('Status: ${a['status']}'),
        if((a['notes'] as String? ?? '').isNotEmpty)Text('Obs.: ${a['notes']}'),
        if(widget.isAdmin)Wrap(children:[
          TextButton(onPressed:()=>change(a['id'] as int,'Confirmado'),child:const Text('Confirmar')),
          TextButton(onPressed:()=>change(a['id'] as int,'Concluído'),child:const Text('Concluir')),
          TextButton(onPressed:()=>change(a['id'] as int,'Cancelado'),child:const Text('Cancelar')),
        ])
      ])));
    });
  }));
}
