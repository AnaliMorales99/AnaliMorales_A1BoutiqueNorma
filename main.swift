import Foundation

struct Producto {
    var nombre: String
    var precio: Double
    var stock: Int
}

var productos = [
    Producto(nombre: "Zapatos", precio: 250, stock: 150),
    Producto(nombre: "Playeras", precio: 100, stock: 700),
    Producto(nombre: "Pantalones", precio: 200, stock: 20),
    Producto(nombre: "Sombreros", precio: 300, stock: 100)
]

func mostrarArticulos() {
    print("\n--- ARTICULOS DISPONIBLES ---")
    for i in 0..<productos.count {
        let p = productos[i]
        print("\(i + 1). \(p.nombre) - Precio: $\(p.precio) - Stock: \(p.stock)")
    }
}

var continuar = true

print("====================================")
print("          BOUTIQUE NORMA")
print("====================================")

while continuar {
    mostrarArticulos()

    print("\nMENU PRINCIPAL")
    print("1. Comprar articulo")
    print("2. Salir")
    print("Selecciona una opcion:")

    if let opcion = readLine() {
        switch opcion {
        case "1":
            mostrarArticulos()
            print("\nIngresa el numero del articulo que deseas comprar:")

            if let seleccion = readLine(),
               let numero = Int(seleccion),
               numero >= 1 && numero <= productos.count {
                let indice = numero - 1

                print("¿Cuantas piezas deseas adquirir?")
                if let entrada = readLine(),
                   let cantidad = Int(entrada),
                   cantidad > 0 {
                    if cantidad <= productos[indice].stock {
                        let total = productos[indice].precio * Double(cantidad)
                        productos[indice].stock -= cantidad

                        print("\n¡Compra realizada con exito!")
                        print("Articulo comprado: \(productos[indice].nombre)")
                        print("Cantidad: \(cantidad)")
                        print("Total a pagar: $\(total)")
                        print("Stock restante: \(productos[indice].stock)")
                    } else {
                        print("\nNo hay suficiente stock, lo sentimos")
                    }
                } else {
                    print("\nPor favor, ingresa una cantidad valida.")
                }
            } else {
                print("\nPor favor, selecciona un numero de articulo valido.")
            }

        case "2":
            print("\nGracias por visitar Boutique Norma. ¡Hasta pronto!")
            continuar = false

        default:
            print("\nOpcion no valida. Intenta nuevamente.")
        }
    }
}