import Foundation



// array
var comida: [String] = ["Macarrão", "Lasanha", "Bife", "Pizza", "Torta"]
comida.append("Sopa")
comida.remove(at: 5)
print("As comidas liberadas são:", terminator: " ")

for elemento in comida {
    print(elemento, terminator: " ")
}
print("\n")





//set
var loteria:Set<Int> = [3,23,5,63,87,14,12]
print("O resultado da loteria é", loteria)
print("\n")
var participantes: Set<Int> = [3,12,5,99,51,52,75,8,9,20,41,44,55,63,999]
print("Os participante que ganharam na loteria foram os participantes:", loteria.intersection(participantes))
print("\n")




//tupla
var computador = [
    (componente: "Ryzen 5 9800x3d", valor: 2799.99),
    (componente: "MSI MAG x870 Tomahawk", valor: 2386.99),
    (componente: "32GB 6000MHz CL30", valor: 3599.99),
    (componente: "RTX 5070", valor: 4599.99),
    (componente: "SSD 1TB", valor: 948.99),
    (componente: "Nautilus 360", valor: 649.99),
    (componente: "Fonte 850W", valor: 599.99),
    (componente: "Outros", valor: 416.99)
]
var total: Double = 0

for item in computador {
    total += item.valor
}
if total < 18000 {
    print("Componentes:")
    
    for item in computador {
        print(item.componente)
    }
} else {
    print("Faca é tramontina!")
}
print("\n")







//dicionário
var tokenizacao = ["r":2,"p":1,"g":1,"a":2,"o":2,"m":1,"ç":1,"ã":1,]
print("Descubra a palavra:")
print("A palavra tem \(tokenizacao["r", default:0]) letras R")
print("A palavra tem \(tokenizacao["p", default:0]) letra P")
print("A palavra tem \(tokenizacao["g", default:0]) letra G")
print("A palavra tem \(tokenizacao["a", default:0]) letras A")
print("A palavra tem \(tokenizacao["o", default:0]) letras O")
print("A palavra tem \(tokenizacao["m", default:0]) letra M")
print("A palavra tem \(tokenizacao["ç", default:0]) letra Ç")
print("A palavra tem \(tokenizacao["ã", default:0]) letra Ã")



//exercicio 1
func calcularProporcoes(array: [Int]) {
    var positivos = 0
    var negativos = 0
    var zeros = 0
    
    for numero in array {
        if numero > 0 {
            positivos += 1
        } else if numero < 0 {
            negativos += 1
        } else {
            zeros += 1
        }
    }
    
    let total = Double(array.count)
    
    let fracPos = Double(positivos) / total
    let fracNeg = Double(negativos) / total
    let fracZero = Double(zeros) / total
    
    print(String(format: "%.6f", fracPos))
    print(String(format: "%.6f", fracNeg))
    print(String(format: "%.6f", fracZero))
}
let array = [-4, 3, -9, 0, 4, 1]
calcularProporcoes(array: array)



//exercicio 2
func obterDetalhesVoo() -> (codigo: String, destino: String, pontual: Bool) {
    return (codigo: "G3-1405", destino: "Rio de Janeiro", pontual: true)
}
let detalhesDoVoo = obterDetalhesVoo()
print("O voo \(detalhesDoVoo.codigo) para \(detalhesDoVoo.destino) está com o status pontual: \(detalhesDoVoo.pontual).")



//exercicio 3
func calcularVendasDoDia() -> (produtosVendidos: Int, valorTotal: Double, clienteDestaque: String) {
    return (235, 4750.80, "Supermercado ABC")
}
let relatorioDeHoje = calcularVendasDoDia()
print("--- Relatório de Vendas [30/08/2025] ---")
print("Produtos Vendidos: \(relatorioDeHoje.produtosVendidos) unidades")
print("Valor Total: R$ \(relatorioDeHoje.valorTotal)")
print("Cliente Destaque do Dia: \(relatorioDeHoje.clienteDestaque)")
print("------------------------------------")