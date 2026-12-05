# Trabalho-PF
# Sistema de Gestão de Biblioteca de Jogos (Fase 2)

Aplicação desenvolvida em Haskell para a gestão de uma coleção pessoal de videojogos, permitindo consultar, procurar, filtrar, adicionar, remover e calcular estatísticas sobre o catálogo de jogos.

---

## Estrutura do Projeto

* `src/Model.hs`: Modelação das entidades principais (`Jogo`, `Estado` e o sinónimo de tipo `Biblioteca`).
* `src/Domain.hs`: Funções puras com a lógica da biblioteca (adicionar, remover, procurar, filtrar e estatísticas).
* `app/Main.hs`: Interface textual (CLI) em ciclo de comandos. É o único ficheiro com IO.
* `test/Testes.hs`: Testes das funções do `Domain.hs` (casos normais, casos limite e situações de erro).
* `projeto.cabal` & `cabal.project`: Configuração de compilação, execução e testes com Cabal.

---

## Modelação de Dados

### Entidade `Jogo`
* `idJogo :: Int` — Identificador numérico único
* `titulo :: String` — Nome do jogo
* `plataforma :: String` — Plataforma (ex: PC, PlayStation, Switch)
* `horas :: Int` — Número de horas jogadas acumuladas
* `estado :: Estado` — Estado atual de progresso

### Tipo de Dados Algébrico `Estado`
* `Pendente`
* `AJogar`
* `Concluido`
* `Abandonado`

---

## Evolução na Fase 2

### Funções reescritas
| Função | Fase 1 | Fase 2 |
|---|---|---|
| `procurarJogo` | recursão, devolvia `[Jogo]` | `filter` + `Maybe Jogo` |
| `removerJogo` | recursão, não avisava se o ID não existia | `filter` + `Either String Biblioteca` |
| `filtrarPorEstado` | recursão | `filter` + composição `(.)` |
| `totalHoras` | recursão | `foldr` |

As funções `adicionarJogo`, `filtrarPorPlataforma` e `contarPorEstado` continuam recursivas, como na Fase 1.

### Funções novas
| Função | O que faz | Conceito usado |
|---|---|---|
| `quantidadeJogos` | quantos jogos tem a biblioteca | `foldr` |
| `jogoMaisJogado` | jogo com mais horas | `foldr` + `Maybe` |
| `titulosDosJogos` | lista com os títulos | `map` |
| `jogosComMaisHorasQue` | jogos com mais de N horas | `filter` + composição |

### Tratamento de erros
* `Maybe`: `procurarJogo` e `jogoMaisJogado` devolvem `Nothing` quando não há resultado.
* `Either`: `removerJogo` devolve `Left` com a mensagem de erro quando o ID não existe, e `Right` com a nova biblioteca quando corre bem.

---

## Como Compilar e Executar

Certifica-te de que tens o GHC e o Cabal instalados no sistema. Na raiz do projeto (`projetofase1`):

### 1. Executar a aplicação
cabal run

### 2. Correr os testes
cabal test

### 3. Abrir o GHCi para testar funções diretamente
cabal repl

---

## Comandos do Menu

    ver : Mostra a lista completa de jogos.
    adicionar : Pede os dados de um novo jogo e insere-o na biblioteca.
    remover : Pede o ID e elimina o jogo correspondente (mostra erro se não existir).
    procurar : Pede o ID e mostra o jogo (ou avisa que não existe).
    filtrarestado : Mostra os jogos com determinado estado e quantos são.
    filtrarplataforma : Filtra os jogos por consola/plataforma (ex: PC).
    maishoras : Mostra os títulos dos jogos com mais de N horas.
    titulos : Mostra só os títulos dos jogos.
    totalhoras : Soma as horas jogadas em toda a biblioteca.
    quantidade : Mostra quantos jogos tem a biblioteca.
    maisjogado : Mostra o jogo com mais horas.
    sair : Fecha o programa.

---

## Realizadores do programa:
    - Santiago Pinto, al2025153355
    - David Morgado, al2025164550
    - Pedro Vieira, al2025154185