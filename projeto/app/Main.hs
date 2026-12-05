module Main where
import Model
import Domain

bibliotecaExemplo :: Biblioteca
bibliotecaExemplo =
  [ Jogo 1 "Elden Ring" "PC" 120 Concluido
  , Jogo 2 "Hollow Knight" "PC" 45 Concluido
  , Jogo 3 "God of War Ragnarok" "PlayStation" 30 AJogar
  , Jogo 4 "Celeste" "PC" 15 Pendente
  ]

main :: IO ()
main =
    putStrLn "=== BEM-VINDO A BIBLIOTECA DE JOGOS ===" >>
    executar bibliotecaExemplo

executar :: Biblioteca -> IO ()
executar bib =
    putStrLn "\n---- Comandos ----\nver\nadicionar\nremover\nprocurar\nfiltrarestado\nfiltrarplataforma\nmaishoras\ntitulos\ntotalhoras\nquantidade\nmaisjogado\nsair" >>
    putStrLn "Opcao:" >>
    getLine >>= \comando ->
    case comando of
        "sair" ->
            putStrLn "Programa terminado com sucesso!"

        "ver" ->
            putStrLn "\n--- Lista de Jogos na Biblioteca ---" >>
            print bib >>
            executar bib

        "adicionar" ->
            putStrLn "ID do jogo:" >>
            readLn >>= \novoId ->
            putStrLn "Titulo do jogo:" >>
            getLine >>= \tit ->
            putStrLn "Plataforma (ex: PC, PlayStation, Switch):" >>
            getLine >>= \plat ->
            putStrLn "Horas jogadas:" >>
            readLn >>= \hrs ->
            putStrLn "Estado (1: Pendente, 2: AJogar, 3: Concluido, 4: Abandonado):" >>
            getLine >>= \opcaoEstado ->
            let est = case opcaoEstado of
                        "1" -> Pendente
                        "2" -> AJogar
                        "3" -> Concluido
                        "4" -> Abandonado
                        _   -> Pendente
                novaBib = adicionarJogo (Jogo novoId tit plat hrs est) bib
            in putStrLn "Jogo adicionado com sucesso!" >>
               print novaBib >>
               executar novaBib

        "remover" ->
            putStrLn "ID do jogo a remover:" >>
            readLn >>= \idRemover ->
            case removerJogo idRemover bib of
                Left erro ->
                    putStrLn erro >>
                    executar bib
                Right novaBib ->
                    putStrLn "Jogo removido com sucesso!" >>
                    print novaBib >>
                    executar novaBib

        "procurar" ->
            putStrLn "ID do jogo a procurar:" >>
            readLn >>= \idProcurar ->
            case procurarJogo idProcurar bib of
                Nothing ->
                    putStrLn "Nao existe nenhum jogo com esse ID." >>
                    executar bib
                Just jogo ->
                    print jogo >>
                    executar bib

        "filtrarestado" ->
            putStrLn "Escolhe o estado (1: Pendente, 2: AJogar, 3: Concluido, 4: Abandonado):" >>
            getLine >>= \opcaoEstado ->
            let est = case opcaoEstado of
                        "1" -> Pendente
                        "2" -> AJogar
                        "3" -> Concluido
                        "4" -> Abandonado
                        _   -> Pendente
            in putStrLn "\n--- Jogos Filtrados ---" >>
               print (filtrarPorEstado est bib) >>
               putStrLn ("Total: " ++ show (contarPorEstado est bib) ++ " jogos") >>
               executar bib

        "filtrarplataforma" ->
            putStrLn "Escreve a plataforma pretendida (ex: PC):" >>
            getLine >>= \plat ->
            putStrLn "\n--- Jogos na Plataforma ---" >>
            print (filtrarPorPlataforma plat bib) >>
            executar bib

        "maishoras" ->
            putStrLn "Mostrar jogos com mais de quantas horas?" >>
            readLn >>= \minimo ->
            print (titulosDosJogos (jogosComMaisHorasQue minimo bib)) >>
            executar bib

        "titulos" ->
            print (titulosDosJogos bib) >>
            executar bib

        "totalhoras" ->
            putStrLn ("\nTotal de horas acumuladas: " ++ show (totalHoras bib) ++ " horas") >>
            executar bib

        "quantidade" ->
            putStrLn ("A biblioteca tem " ++ show (quantidadeJogos bib) ++ " jogos.") >>
            executar bib

        "maisjogado" ->
            case jogoMaisJogado bib of
                Nothing ->
                    putStrLn "A biblioteca esta vazia." >>
                    executar bib
                Just jogo ->
                    putStrLn ("Jogo mais jogado: " ++ titulo jogo ++ " (" ++ show (horas jogo) ++ " horas)") >>
                    executar bib

        _ ->
            putStrLn "Comando nao reconhecido. Tenta novamente." >>
            executar bib