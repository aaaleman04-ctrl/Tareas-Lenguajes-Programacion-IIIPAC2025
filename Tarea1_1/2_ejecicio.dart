
//Ejercicio 2 ----- Inventario de Productos

void main() {

Map<int, Map> inventario = {
  1 : {
    'nombre' : 'Laptop',
    'cantidad' : 5,
    'precio' : 1200.0
  },
  2 : {
    'nombre' : 'Mouse',
    'cantidad' : 20,
    'precio' : 25.0
  },
  3 : {
    'nombre' : 'Tablet',
    'cantidad' : 10,
    'precio' : 1000.0
  }
};

void actualizarCantidad(Map inventario, int idProducto, int nuevaCantidad) {
  inventario[idProducto]['cantidad'] = nuevaCantidad;
} 

double? calcularValorTotal(Map inventario) {
  double valorTotal = 0.0;

  for (var producto in inventario.values) {
    valorTotal += producto['cantidad'] * producto['precio'];
  }

return valorTotal;

}

print("Inventario inicial: \n$inventario\n");

actualizarCantidad(inventario, 1, 3);

print("Inventario despues de la actualizacion: \n$inventario\n");

final valorTotal = calcularValorTotal(inventario);

print('Valor total del inventario: $valorTotal');


}