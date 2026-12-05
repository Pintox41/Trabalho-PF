module Main where

import Model
import Domain
import System.Exit (exitFailure)


-- Dados de teste (a mesma biblioteca do Main)

bib :: Biblioteca
bib =
  [ Jogo 1 "Elden Ring" "PC" 120 Concluido
  , Jogo 2 "Hollow Knight" "PC" 45 Concluido
  , Jogo 3 "God of War Ragnarok" "PlayStation" 30 AJogar
  , Jogo 4 "Celeste" "PC" 15 Pendente
  ]

jogoNovo :: Jogo
jogoNovo = Jogo 5 "Hades" "Switch" 60 AJogar


-- Casos normais

testeAdicionar :: Bool
testeAdicionar =
  titulosDosJogos (adicionarJogo jogoNovo bib)
  == ["Elden Ring", "Hollow Knight", "God of War Ragnarok", "Celeste", "Hades"]

testeRemover :: Bool
testeRemover =
  removerJogo 1 bib
  == Right [ Jogo 2 "Hollow Knight" "PC" 45 Concluido
           , Jogo 3 "God of War Ragnarok" "PlayStation" 30 AJogar
           , Jogo 4 "Celeste" "PC" 15 Pendente ]

testeProcurar :: Bool
testeProcurar =
  procurarJogo 2 bib == Just (Jogo 2 "Hollow Knight" "PC" 45 Concluido)

testeFiltrarEstado :: Bool
testeFiltrarEstado =
  titulosDosJogos (filtrarPorEstado Concluido bib) == ["Elden Ring", "Hollow Knight"]

testeFiltrarPlataforma :: Bool
testeFiltrarPlataforma =
  titulosDosJogos (filtrarPorPlataforma "PC" bib) == ["Elden Ring", "Hollow Knight", "Celeste"]

testeTotalHoras :: Bool
testeTotalHoras = totalHoras bib == 210

testeContarPorEstado :: Bool
testeContarPorEstado = contarPorEstado Concluido bib == 2

testeQuantidade :: Bool
testeQuantidade = quantidadeJogos bib == 4

testeMaisJogado :: Bool
testeMaisJogado =
  jogoMaisJogado bib == Just (Jogo 1 "Elden Ring" "PC" 120 Concluido)

testeTitulos :: Bool
testeTitulos =
  titulosDosJogos bib == ["Elden Ring", "Hollow Knight", "God of War Ragnarok", "Celeste"]

testeMaisHorasQue :: Bool
testeMaisHorasQue =
  titulosDosJogos (jogosComMaisHorasQue 40 bib) == ["Elden Ring", "Hollow Knight"]


-- Casos limite

testeAdicionarListaVazia :: Bool
testeAdicionarListaVazia = adicionarJogo jogoNovo [] == [jogoNovo]

testeAdicionarIdRepetido :: Bool
testeAdicionarIdRepetido =
  titulosDosJogos (adicionarJogo (Jogo 1 "Outro" "PC" 0 Pendente) bib)
  == ["Outro", "Hollow Knight", "God of War Ragnarok", "Celeste"]

testeRemoverUnicoJogo :: Bool
testeRemoverUnicoJogo = removerJogo 5 [jogoNovo] == Right []

testePlataformaSemJogos :: Bool
testePlataformaSemJogos = filtrarPorPlataforma "Xbox" bib == []

testeMaisHorasNoLimite :: Bool
testeMaisHorasNoLimite = jogosComMaisHorasQue 120 bib == []

testeListaVazia :: Bool
testeListaVazia =
  totalHoras [] == 0 &&
  quantidadeJogos [] == 0 &&
  contarPorEstado Concluido [] == 0 &&
  titulosDosJogos [] == []


-- Situacoes de erro

testeRemoverInexistente :: Bool
testeRemoverInexistente =
  removerJogo 99 bib == Left "Nao existe nenhum jogo com o ID 99"

testeRemoverListaVazia :: Bool
testeRemoverListaVazia =
  removerJogo 1 [] == Left "Nao existe nenhum jogo com o ID 1"

testeProcurarInexistente :: Bool
testeProcurarInexistente = procurarJogo 99 bib == Nothing

testeMaisJogadoListaVazia :: Bool
testeMaisJogadoListaVazia = jogoMaisJogado [] == Nothing


-- Agrupamento dos testes

testesNormais :: Bool
testesNormais =
  testeAdicionar && testeRemover && testeProcurar &&
  testeFiltrarEstado && testeFiltrarPlataforma && testeTotalHoras &&
  testeContarPorEstado && testeQuantidade && testeMaisJogado &&
  testeTitulos && testeMaisHorasQue

testesLimite :: Bool
testesLimite =
  testeAdicionarListaVazia && testeAdicionarIdRepetido && testeRemoverUnicoJogo &&
  testePlataformaSemJogos && testeMaisHorasNoLimite && testeListaVazia

testesErro :: Bool
testesErro =
  testeRemoverInexistente && testeRemoverListaVazia &&
  testeProcurarInexistente && testeMaisJogadoListaVazia


-- Execucao dos testes

main :: IO ()
main = do
  putStrLn "========================================"
  putStrLn "   TESTES DA BIBLIOTECA DE JOGOS   "
  putStrLn "========================================"

  putStrLn "----- Casos normais -----"
  putStrLn ("Adicionar jogo: " ++ show testeAdicionar)
  putStrLn ("Remover jogo: " ++ show testeRemover)
  putStrLn ("Procurar jogo: " ++ show testeProcurar)
  putStrLn ("Filtrar por estado: " ++ show testeFiltrarEstado)
  putStrLn ("Filtrar por plataforma: " ++ show testeFiltrarPlataforma)
  putStrLn ("Total de horas: " ++ show testeTotalHoras)
  putStrLn ("Contar por estado: " ++ show testeContarPorEstado)
  putStrLn ("Quantidade de jogos: " ++ show testeQuantidade)
  putStrLn ("Jogo mais jogado: " ++ show testeMaisJogado)
  putStrLn ("Titulos dos jogos: " ++ show testeTitulos)
  putStrLn ("Jogos com mais de 40 horas: " ++ show testeMaisHorasQue)

  putStrLn ""
  putStrLn "----- Casos limite -----"
  putStrLn ("Adicionar a lista vazia: " ++ show testeAdicionarListaVazia)
  putStrLn ("Adicionar com ID repetido: " ++ show testeAdicionarIdRepetido)
  putStrLn ("Remover o unico jogo: " ++ show testeRemoverUnicoJogo)
  putStrLn ("Plataforma sem jogos: " ++ show testePlataformaSemJogos)
  putStrLn ("Mais horas no limite: " ++ show testeMaisHorasNoLimite)
  putStrLn ("Funcoes com lista vazia: " ++ show testeListaVazia)

  putStrLn ""
  putStrLn "----- Situacoes de erro -----"
  putStrLn ("Remover ID inexistente: " ++ show testeRemoverInexistente)
  putStrLn ("Remover de lista vazia: " ++ show testeRemoverListaVazia)
  putStrLn ("Procurar ID inexistente: " ++ show testeProcurarInexistente)
  putStrLn ("Mais jogado em lista vazia: " ++ show testeMaisJogadoListaVazia)

  putStrLn "========================================"
  if testesNormais && testesLimite && testesErro
    then putStrLn "  RESULTADO: TODOS OS TESTES PASSARAM!  "
    else do
      putStrLn "  RESULTADO: EXISTEM TESTES A FALHAR!  "
      exitFailure
  putStrLn "========================================"