//Ejercicio 1 ----- Gestion de Empleados

import '1_Empleado.dart';

void main() {
  List<Empleado> empleados = [
    Empleado('Juan', 101, 50000.0),
    Empleado('Ana', 102, 60000.0),
  ];

  //Antes del aumento
  print('Salarios antes del aumento:');
  empleados.forEach((empleado) => print("- ${empleado}"));

  //Se hace el aumento
  aumentarSalario(empleados, porcentaje: 10);

  //Imprimir salarios despues del momento
  print("\nSalarios despues del aumento:");

  empleados.forEach((empleado) => print("- ${empleado}"));
}

