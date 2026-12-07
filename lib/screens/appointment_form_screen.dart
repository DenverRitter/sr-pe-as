import 'package:flutter/material.dart';
import '../database/app_database.dart';
class AppointmentFormScreen extends StatefulWidget{
  final int userId; const AppointmentFormScreen({super.key,required this.userId});
  @override State<AppointmentFormScreen> createState()=>_AppointmentFormScreenState();
}
class _AppointmentFormScreenState extends State<AppointmentFormScreen>{
  List<Map<String,Object?>> services=[],vehicles=[]; int? serviceId,vehicleId;
  DateTime date=DateTime.now().add(const Duration(days:1)); final notes=TextEditingController(); bool loading=true,saving=false;
  @override void initState(){super.initState();load();}
  Future<void> load()async{final s=await AppDatabase.instance.services();final v=await AppDatabase.instance.vehicles(widget.userId);if(!mounted)return;setState((){services=s;vehicles=v;serviceId=s.isEmpty?null:s.first['id'] as int;vehicleId=v.isEmpty?null:v.first['id'] as int;loading=false;});}
  Future<void> chooseDate()async{final d=await showDatePicker(context:context,initialDate:date,firstDate:DateTime.now(),lastDate:DateTime.now().add(const Duration(days:365)));if(d==null||!mounted)return;final t=await showTimePicker(context:context,initialTime:TimeOfDay.fromDateTime(date));if(t!=null)setState(()=>date=DateTime(d.year,d.month,d.day,t.hour,t.minute));}
  Future<void> submit()async{if(serviceId==null||vehicleId==null)return;setState(()=>saving=true);await AppDatabase.instance.createAppointment(userId:widget.userId,vehicleId:vehicleId!,serviceId:serviceId!,date:date,notes:notes.text.trim());if(mounted)Navigator.pop(context,true);}
  @override void dispose(){notes.dispose();super.dispose();}
  @override Widget build(BuildContext c)=>Scaffold(appBar:AppBar(title:const Text('Novo agendamento')),body:loading?const Center(child:CircularProgressIndicator()):ListView(padding:const EdgeInsets.all(18),children:[
    if(vehicles.isEmpty)const Text('Cadastre um veículo antes de agendar.'),
    if(services.isEmpty)const Text('Nenhum serviço disponível.'),
    if(vehicles.isNotEmpty&&services.isNotEmpty)...[
      DropdownButtonFormField<int>(value:vehicleId,decoration:const InputDecoration(labelText:'Veículo'),items:vehicles.map((v)=>DropdownMenuItem(value:v['id'] as int,child:Text('${v['model']} • ${v['plate']}'))).toList(),onChanged:(v)=>setState(()=>vehicleId=v)),
      const SizedBox(height:12),
      DropdownButtonFormField<int>(value:serviceId,decoration:const InputDecoration(labelText:'Serviço'),items:services.map((v)=>DropdownMenuItem(value:v['id'] as int,child:Text(v['name'] as String))).toList(),onChanged:(v)=>setState(()=>serviceId=v)),
      const SizedBox(height:12),
      OutlinedButton.icon(onPressed:chooseDate,icon:const Icon(Icons.calendar_month),label:Text('${date.day.toString().padLeft(2,'0')}/${date.month.toString().padLeft(2,'0')}/${date.year} • ${TimeOfDay.fromDateTime(date).format(context)}')),
      TextField(controller:notes,maxLines:3,decoration:const InputDecoration(labelText:'Observações (opcional)')),
      const SizedBox(height:18),
      FilledButton(onPressed:saving?null:submit,child:Text(saving?'Salvando...':'Solicitar agendamento')),
    ]
  ]));
}
