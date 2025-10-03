
// Ejercicio 3 ----- Agenda de Contactos

/* 
Utilicé los Futures y async/await para simular como si se estuviera tardando en eliminar o buscar un contacto en una agenda de contactos. 

Revisé el repositorio y no encontré ningún código referente a los Futures, pero decidí hacerlo con Futures porque ya conocía el uso de ellos, con este ejercicio pude afianzar ese conocimiento. 
*/



Future eliminarContacto(List agenda, {required String nombreEliminar}) async{
  print("Eliminando a '$nombreEliminar'...");

   return await Future.delayed(Duration(seconds:3), (){
      agenda.removeWhere( (contacto) => contacto['nombre'].toLowerCase() == nombreEliminar.toLowerCase());
    }
    );
  }

  Future<Map<String, String>?> buscarContacto(List agenda, {required String nombreBusqueda}) async {
    print("Buscando a '$nombreBusqueda'...");

  return await Future.delayed(Duration(seconds:3), () {
    for (var contacto in agenda) {
      if (contacto['nombre'] == nombreBusqueda) {
        print('Contacto encontrado: $contacto \n');
      }
      else {
        return null;
      }
    }
    return null;
  });
 }


void main() async{

 List<Map<String, String>> agenda = [
  {'nombre' : 'Pedro', 'telefono' : '123456789', 'email' : 'pedro@mail.com'},
  {'nombre' : 'Maria', 'telefono' : '987654321', 'email' : 'maria@mail.com'},
  {'nombre' : 'Luis', 'telefono' : '55555555', 'email' : 'luis@mail.com'}
 ];

//Buscar el contaco
await buscarContacto(agenda, nombreBusqueda: "Pedro");

//Eliminamos un contacto
await eliminarContacto(agenda, nombreEliminar: "Pedro");

//Imprimimos el resultado
print("Agenda despúes de la eliminación: ");

agenda.forEach((contacto) => print(contacto));


}