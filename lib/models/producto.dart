import 'dart:convert';

List<Producto> productoFromJson(String str) =>
    List<Producto>.from(json.decode(str).map((x) => Producto.fromJson(x)));

String productoToJson(Producto data) => json.encode(data.toJson());

class Producto {
  Producto({
    required this.id,
    required this.nombre,
    required this.precio,
    required this.existencia,
    required this.fechaRegistro,
  });

  String id;
  String nombre;
  double precio;
  int existencia;
  DateTime fechaRegistro;

  factory Producto.fromJson(Map<String, dynamic> json) => Producto(
    id: json["id"],
    nombre: json["nombre"],

    // CORRECCIÓN FINAL: Convierte precio a double
    precio: (json["precio"] as num).toDouble(),

    // CORRECCIÓN FINAL: Convierte existencia a int
    existencia: (json["existencia"] as num).toInt(),

    fechaRegistro: DateTime.parse(json["fechaRegistro"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "nombre": nombre,
    "precio": precio,
    "existencia": existencia,
    "fechaRegistro": fechaRegistro.toIso8601String(),
  };
}
