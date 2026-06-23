import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

void main(){
  runApp(ListaDepositos());

}

class ListaDepositos extends StatelessWidget {
  const ListaDepositos({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: Cuerpo(),
    );
  }
}

class Cuerpo extends StatelessWidget {
  const Cuerpo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Lista Depositos"),),
      body: Column(
        children: [
          Text("Lista Depositos"),
          Flexible(child: listaDepositos())
        ],
      ),
    );
  }
}

//leer json externo (url)
Future<List> leer(String url) async {
  final respuesta = await http.get(Uri.parse(url));


 return json.decode(respuesta.body);
}

Widget imgPicture1(){
  return (
    Image.asset("assets/image/banco.jpg",)
  );
}
    
//lista Depositos

Widget listaDepositos(){
  String url = 'https://jritsqmet.github.io/web-api/depositos.json';

  return FutureBuilder(future: leer(url), builder:(context, snapshot) {
    if (snapshot.hasData) {
      final data = snapshot.data !;

      return ListView.builder(itemCount: data.length, itemBuilder:(context, index) {
        final item = data[index];

        return Card(
          color: const Color.fromARGB(184, 255, 112, 16),
          child: ListTile(
            title: Text( "${item ['banco']}"),
            subtitle: Text("Cuenta de destino: ${item['destino']['número_cuenta']}"),
             leading: Image.network(item['detalles']['imagen_comprobante']),
            
            onTap: () => verMas(context, item),
            trailing: IconButton(onPressed: ()=> alertaEstado(context, item['detalles']['estado']), icon: Icon(Icons.table_rows_outlined)),
          ),
        );
      },);
    }else{
      return Center(child: (CircularProgressIndicator()));
    }
  },);
}

//MODAL
void verMas(BuildContext context, depositos){
  showDialog(context: context, builder:(context) => 
  AlertDialog(
    title: Text( depositos['id']),
    content: Column(children: [
      Image.network(depositos['detalles']['imagen_comprobante']),
      Text("Cuenta de Origen: ${depositos['destino']['número_cuenta']} "),
      Text("Tipo de cuenta: ${depositos['destino']['tipo_cuenta']}"),
      Text("Metodo de pago: ${depositos['detalles']['método_pago']}"),
    ],),

  )
  ,);
}

void alertaEstado(BuildContext context, String estado) {
  showDialog(
    context: context,
    builder: (context) => 
    AlertDialog(
      title: Text("Estado del Depósito"),
      content: Text("El estado actual es: $estado"),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context), 
          child: Text("OK"),
        )
      ],
    ),
  );
}