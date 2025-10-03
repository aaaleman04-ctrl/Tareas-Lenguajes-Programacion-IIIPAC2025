
class Coche {

  String marca;
  String modelo;
  int anio;
  String color;

  Coche(this.marca, this.modelo, {this.anio = 2022, this.color = "Undefined"});

}

void mostrarDetalle(Coche coche, bool incluirColor) {
  if (incluirColor) {
    print('Marca: ${coche.marca}, Modelo: ${coche.modelo}, Año: ${coche.anio}, Color: ${coche.color}\n');
  }
  else {
    print('Marca: ${coche.marca}, Modelo: ${coche.modelo}, Año: ${coche.anio}\n');
  }
}