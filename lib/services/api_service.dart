import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/producto.dart';

class ApiService {
  static const String _baseUrl = 'http://miapiunach.somee.com/api';

  // 1. GET /api/Productos
  Future<List<Producto>> getProductos() async {
    final response = await http.get(Uri.parse('$_baseUrl/Productos'));

    if (response.statusCode == 200) {
      return productoFromJson(response.body);
    } else {
      throw Exception('Fallo al cargar productos');
    }
  }

  // 2. POST /api/Productos
  // CORRECCIÓN: 'precio' ahora es double
  Future<Producto> createProducto(
    String nombre,
    double precio,
    int existencia,
  ) async {
    final nuevoProducto = {
      "id": "3fa85f64-5717-4562-b3fc-2c963f66afa6",
      "nombre": nombre,
      "precio": precio, // Se enviará como double
      "existencia": existencia,
      "fechaRegistro": DateTime.now().toIso8601String(),
    };

    final response = await http.post(
      Uri.parse('$_baseUrl/Productos'),
      headers: <String, String>{
        'Content-Type': 'application/json; charset=UTF-8',
      },
      body: jsonEncode(nuevoProducto),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      return Producto.fromJson(jsonDecode(response.body));
    } else {
      throw Exception(
        'Fallo al crear el producto. Código: ${response.statusCode}',
      );
    }
  }

  // 3. PUT /api/Productos/{id}
  Future<bool> updateProducto(Producto producto) async {
    final response = await http.put(
      Uri.parse('$_baseUrl/Productos/${producto.id}'),
      headers: <String, String>{
        'Content-Type': 'application/json; charset=UTF-8',
      },
      body: productoToJson(producto),
    );

    return response.statusCode == 200 || response.statusCode == 204;
  }

  // 4. DELETE /api/Productos/{id}
  Future<bool> deleteProducto(String id) async {
    final response = await http.delete(Uri.parse('$_baseUrl/Productos/$id'));

    return response.statusCode == 200 || response.statusCode == 204;
  }
}