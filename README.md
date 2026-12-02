#  Impostor 🎭

Aplicativo desenvolvido para o Swift Student Challenge com foco em promover interação social entre amigos e familiares. A proposta do projeto é utilizar o iPhone como facilitador da experiência, incentivando a comunicação e a diversão entre os participantes, em vez de centralizar a atenção na tela.

##  Sobre o Projeto 📱

O jogo é baseado na dinâmica do clássico "Impostor". A cada rodada, uma palavra secreta é sorteada para os jogadores, exceto para um participante escolhido aleatoriamente como impostor. Enquanto os demais conhecem a palavra, o impostor deve tentar se passar por um deles sem saber qual é o tema.

Ao final da discussão, os participantes votam para identificar o impostor. O aplicativo gerencia toda a lógica da partida, incluindo sorteio de papéis, temporizador, temas e sistema de pontuação.

##  Funcionalidades ✨

- Cadastro e seleção de participantes
- Sorteio aleatório do impostor
- Múltiplos temas de palavras
- Temporizador para as rodadas
- Sistema de pontuação
- Ranking de vencedores
- Feedback tátil utilizando CoreHaptics
- Interface acessível para diferentes faixas etárias

##  Tecnologias Utilizadas 🛠

### Linguagem
- Swift

### Frameworks
- SwiftUI — construção da interface
- SwiftData — persistência de dados e rankings
- CoreHaptics — feedback tátil durante a experiência

##  Objetivo 🎯

Criar uma experiência divertida e acessível que incentive a interação presencial entre amigos e familiares, utilizando a tecnologia como apoio à dinâmica do jogo.

##  Autor 👨‍💻

João Pedro Pioltini de Oliveira

## Testes automatizados

Abra `OutOfPlace.xcodeproj`, selecione o esquema **OutOfPlace** e um simulador de iPhone e execute **Product > Test (⌘U)**. O projeto referencia os mesmos arquivos do pacote `OutOfPlace.swiftpm`, que continua disponível para o Swift Playgrounds.

A suíte inclui testes unitários das regras do jogo e do timer e testes de interface dos principais fluxos de navegação. Instruções e cobertura: [Tests/README.md](Tests/README.md).

```bash
./Tests/run-tests.sh
```
