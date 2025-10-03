
//Ejercicio 5 ---- Notas de Estudiante

void main() {

Map<String, List<double>> notasEstudiantes = {
   'Juan' : [8, 9, 5, 7],
   'Maria' : [7, 8, 4, 8],
   'Luis' : [9, 9, 7, 8]
};

for (var estudiante in notasEstudiantes.keys) {
  print('Promedio de $estudiante: ${calcularPromedio(notasEstudiantes[estudiante]!)}');
}

print('\n');

print(obtenerMejorEstudiante(notasEstudiantes));

}

double calcularPromedio(List<double> notas) {
  double promedio = 0;

  for (double nota in notas) {
    promedio += nota;
  }

  return promedio / notas.length;

}

String obtenerMejorEstudiante(Map<String, List<double>> notasEstudiantes) {

  String mejorEstudiante = '';
  double mejorPromedio = 0;

for (var estudiante in notasEstudiantes.keys) {

  if ( calcularPromedio(notasEstudiantes[estudiante]!) > mejorPromedio) {
    mejorPromedio = calcularPromedio(notasEstudiantes[estudiante]!);
    mejorEstudiante = estudiante;
  }
}

return 'El mejor estudiante es $mejorEstudiante con un promedio de $mejorPromedio';

}