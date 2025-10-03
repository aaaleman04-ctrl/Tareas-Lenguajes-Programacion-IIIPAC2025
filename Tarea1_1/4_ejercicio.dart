
import '4_Coche.dart';

//Ejercicio 4 ----- Coche y sus Propiedades

void main() {

final c1 = Coche("Toyota", "Corolla");
final c2 = Coche("Ford", "Mustang", anio: 1969, color: "Rojo");

print("Detalles del coche 1: ");
mostrarDetalle(c1, true);

print("Detalles del coche 2: ");
mostrarDetalle(c2, true);

print("Detalles del coche 1 (sin color): ");
mostrarDetalle(c1, false);

print("Detalles del coche 2 (sin color): ");
mostrarDetalle(c2, false);

}