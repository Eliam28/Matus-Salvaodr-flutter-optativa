import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:matus_flutter/dto/LoginResponse.dart';

Future<List<dynamic>> fetchProductos() async {
  final response = await http.get(Uri.parse("https://fakestoreapi.com/products"));

  if(response.statusCode == 200){
    return jsonDecode(response.body);
  }

  throw Exception("Error al obtener los productos");
}

Future<dynamic> fetchProducto(int id) async {
  final response = await http.get(Uri.parse("https://fakestoreapi.com/products/$id"));

  if(response.statusCode == 200){
    return jsonDecode(response.body);
  }

  throw Exception("Error al obtener el producto");
  
}

Future<dynamic> login(String username, String password) async {
  final response = await http.post(
    Uri.parse("https://dummyjson.com/docs/auth"),
    
    headers: {
      'Content-Type': 'application/json'
    },

    body: jsonEncode({
      "username":username,
      "password":password
    })
  );

  if (response == 200){
    return jsonDecode(response.body);
  }

  throw Exception("Usuario o contrasela incorrectos");
}

Future<Loginresponse> fetchLogin() async {
  final response = await http.get(Uri(""));

  try {
    if (response.statusCode != 200){
      throw Exception("Error al cargar usuarios");
    }
    return Loginresponse.fromJson(jsonDecode(response.body));
  }
  catch (e){
    throw
  }



}