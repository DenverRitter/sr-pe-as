import 'package:flutter/material.dart';
import '../database/app_database.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});
  @override State<RegisterScreen> createState()=>_RegisterScreenState();
}
class _RegisterScreenState extends State<RegisterScreen>{
  final name=TextEditingController(),email=TextEditingController(),password=TextEditingController();
  String? error; bool busy=false;
  Future<void> save() async {
    if(name.text.trim().isEmpty||email.text.trim().isEmpty||password.text.length<6){setState(()=>error='Informe nome, e-mail e senha com pelo menos 6 caracteres.');return;}
    setState(()=>busy=true);
    try{
      await AppDatabase.instance.register(name.text,email.text,password.text);
      if(!mounted)return; Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('Conta criada. Faça login.')));
    }catch(_){if(mounted)setState(()=>error='E-mail já cadastrado.');}
    if(mounted)setState(()=>busy=false);
  }
  @override void dispose(){name.dispose();email.dispose();password.dispose();super.dispose();}
  @override Widget build(BuildContext context)=>Scaffold(appBar:AppBar(title:const Text('Criar conta')),
    body:ListView(padding:const EdgeInsets.all(20),children:[
      TextField(controller:name,decoration:const InputDecoration(labelText:'Nome completo')),
      const SizedBox(height:12),TextField(controller:email,decoration:const InputDecoration(labelText:'E-mail')),
      const SizedBox(height:12),TextField(controller:password,obscureText:true,decoration:const InputDecoration(labelText:'Senha (mínimo 6 caracteres)')),
      if(error!=null)Text(error!,style:const TextStyle(color:Colors.red)),
      const SizedBox(height:20),FilledButton(onPressed:busy?null:save,child:Text(busy?'Salvando...':'Cadastrar')),
    ]));
}
