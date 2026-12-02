# Swift Student Challenge
> Status do Projeto: Em desenvolvimento :warning:

##  Descrição do projeto
App de jogos em que o celular é apenas um facilitador da experiência.

##  Como será o projeto
O projeto trata-se de desenvolver um aplicativo de jogos para Iphone, voltado a famílias e amigos, no qual o celular atua como um facilitador da experiência, e não como o protagonista. O aplicativo será pensado para promover interação real entre as pessoas, oferecendo um design acessível para diferentes idades, além de níveis de dificuldade adaptados a cada faixa etária.

O MVP do app será composto pelo jogo Impostor, onde um dos jogadores, o impostor, não saberá a palavra, enquanto os outros jogadores saberão e tentarão descobrir quem é o impostor. O app contará com um algoritmo para determinar aleatoriamente quem é o impostor, um timer para a partida, uma lista de participantes, diferentes temas de palavras e a pontuação dos vencedores da partida.


## Linguagem de desenvolvimento

<img 
    align="left" 
    alt="Swift"
    title="Swift" 
    width="30px" 
    style="padding-right: 10px;" 
    src= "https://www.svgrepo.com/show/374112/swift.svg"
/>
Swift

## Frameworks utilizados

Interface: SwiftUI (declarativa e acessível)

Persistência de Dados: SwiftData (armazenamento de perfis e rankings)

Experiência Sensorial: CoreHaptics (feedback tátil imersivo durante o sorteio e o timer)

## Funcionalidades
Seleção de participantes

Determinação do impostor

Timer do jogo

Ranking de vencedores

## Autor
João Pedro Pioltini de Oliveira


## Testes automatizados

Abra `OutOfPlace.xcodeproj`, selecione o esquema **OutOfPlace** e um simulador de iPhone e execute **Product > Test (⌘U)**. O projeto referencia os mesmos arquivos do pacote `OutOfPlace.swiftpm`, que continua disponível para o Swift Playgrounds.

A suíte inclui testes unitários das regras do jogo e do timer e testes de interface dos principais fluxos de navegação. Instruções e cobertura: [Tests/README.md](Tests/README.md).

```bash
./Tests/run-tests.sh
```
