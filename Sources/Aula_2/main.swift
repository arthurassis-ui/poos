import Foundation

//Atividade 1
struct Livro {
    var titulo: String
    var autor: String
    var anoPublicacao: Int
    func exibirDetalhes() {
        print("Título: \(titulo)")
        print("Autor: \(autor)")
        print("Ano: \(anoPublicacao)")
        print("----------------------")
    }
}
let livro1 = Livro(titulo: "1984", autor: "George Orwell", anoPublicacao: 1949)
let livro2 = Livro(titulo: "O Iluminado", autor: "Stephen King", anoPublicacao: 1977)
livro1.exibirDetalhes()
livro2.exibirDetalhes()
print("\n")



//Atividade 2
enum EstacaoDoAno {
    case primavera
    case verao
    case outono
    case inverno
}
class Calendario {
    static func getMensagem(para estacao: EstacaoDoAno) -> String {
        switch estacao {
        case .primavera:
            return "É primavera"
        case .verao:
            return "É verão"
        case .outono:
            return "É outono"
        case .inverno:
            return "É inverno"
        }
    }
}
print(Calendario.getMensagem(para: .primavera))
print(Calendario.getMensagem(para: .verao))
print(Calendario.getMensagem(para: .outono))
print(Calendario.getMensagem(para: .inverno))
print("\n")





//Atividade 3
enum StatusPedido {
    case recebido
    case processando
    case enviado
    case entregue
}
class Pedido {
    var id: Int
    var descricao: String
    var status: StatusPedido
    init(id: Int, descricao: String, status: StatusPedido) {
        self.id = id
        self.descricao = descricao
        self.status = status
    }
    func atualizarStatus(novoStatus: StatusPedido) {
        self.status = novoStatus
        print("Pedido \(id) agora está: \(status)")
    }
}
let pedido = Pedido(id: 1, descricao: "Notebook", status: .recebido)
pedido.atualizarStatus(novoStatus: .enviado)
pedido.atualizarStatus(novoStatus: .entregue)
print("\n")