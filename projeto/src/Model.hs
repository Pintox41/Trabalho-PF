module Model where

data Estado = Pendente | AJogar | Concluido | Abandonado
  deriving (Show, Read, Eq)

data Jogo = Jogo
  { idJogo     :: Int
  , titulo     :: String
  , plataforma :: String   
  , horas      :: Int
  , estado     :: Estado   
  } deriving (Show, Read, Eq)


type Biblioteca = [Jogo]
