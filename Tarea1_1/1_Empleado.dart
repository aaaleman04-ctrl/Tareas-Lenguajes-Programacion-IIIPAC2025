class Empleado {
  String nombre;
  int id;
  double salario;

  Empleado(this.nombre, this.id, this.salario);

  @override
  String toString() {
    return 'Empleado: $nombre, ID: $id, Salario: $salario';
  }
}

void aumentarSalario(List<Empleado> empleados, {required double porcentaje}) {
  empleados.forEach(
    (empleado) => empleado.salario += empleado.salario * (porcentaje / 100),
  );
}

