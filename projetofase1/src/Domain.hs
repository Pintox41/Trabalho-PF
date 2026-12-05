module Domain where

import Model


adicionarJogo :: Jogo -> Biblioteca -> Biblioteca
adicionarJogo j [] = [j]
adicionarJogo j (x:xs)
  | idJogo j == idJogo x = j : xs
  | otherwise            = x : adicionarJogo j xs


removerJogo :: Int -> Biblioteca -> Either String Biblioteca
removerJogo idAlvo bib =
  case procurarJogo idAlvo bib of
    Nothing -> Left ("Nao existe nenhum jogo com o ID " ++ show idAlvo)
    Just _  -> Right (filter ((/= idAlvo) . idJogo) bib)



procurarJogo :: Int -> Biblioteca -> Maybe Jogo
procurarJogo idAlvo bib =
  case filter ((== idAlvo) . idJogo) bib of
    []    -> Nothing
    (j:_) -> Just j


filtrarPorPlataforma :: String -> Biblioteca -> Biblioteca
filtrarPorPlataforma _ [] = []
filtrarPorPlataforma platAlvo (x:xs)
  | plataforma x == platAlvo = x : filtrarPorPlataforma platAlvo xs
  | otherwise                = filtrarPorPlataforma platAlvo xs


filtrarPorEstado :: Estado -> Biblioteca -> Biblioteca
filtrarPorEstado estAlvo = filter ((== estAlvo) . estado)


totalHoras :: Biblioteca -> Int
totalHoras = foldr (\j acc -> horas j + acc) 0



contarPorEstado :: Estado -> Biblioteca -> Int
contarPorEstado _ [] = 0
contarPorEstado estAlvo (x:xs)
  | estado x == estAlvo = 1 + contarPorEstado estAlvo xs
  | otherwise           = contarPorEstado estAlvo xs


quantidadeJogos :: Biblioteca -> Int
quantidadeJogos = foldr (\_ acc -> acc + 1) 0


jogoMaisJogado :: Biblioteca -> Maybe Jogo
jogoMaisJogado []     = Nothing
jogoMaisJogado (x:xs) = Just (foldr maisHoras x xs)
  where
    maisHoras a b
      | horas a >= horas b = a
      | otherwise          = b


titulosDosJogos :: Biblioteca -> [String]
titulosDosJogos bib = map titulo bib



jogosComMaisHorasQue :: Int -> Biblioteca -> Biblioteca
jogosComMaisHorasQue minimo bib = filter ((> minimo) . horas) bib