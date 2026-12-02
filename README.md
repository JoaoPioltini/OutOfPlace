# OutOfPlace (Impostor) 🎭

Aplicativo iOS desenvolvido para o **Swift Student Challenge** com foco em promover interação social presencial entre amigos e familiares, usando o iPhone como apoio à dinâmica do jogo em vez de centralizar a atenção na tela.

## Demonstração visual

<!-- Adicione aqui um GIF curto ou 2–3 screenshots do app -->
- **Baixar / Executar:** [Repositório no GitHub](https://github.com/JoaoPioltini/OutOfPlace) (`OutOfPlace.swiftpm` para Swift Playgrounds ou `OutOfPlace.xcodeproj` no Xcode).

## Problema, público e status atual

- **Problema:** Jogos de dedução social em grupo costumam depender de papel/caneta ou de aplicativos que exigem vários celulares.
- **Público:** Grupos de 3 a 10 amigos ou familiares jogando presencialmente com um único iPhone.
- **Status atual:** Concluído (versão de portfólio com suíte de testes unitários e de interface).

## Contribuição individual

Projeto desenvolvido integralmente por **João Pedro Pioltini de Oliveira** (design de interface, lógica do jogo, timer, feedback tátil e testes automatizados).

## Funcionalidades ✨

- Cadastro e seleção de 3 a 10 participantes
- Sorteio aleatório do impostor e da palavra secreta
- Múltiplos temas de palavras (incluindo modo aleatório e dica opcional para o impostor)
- Temporizador configurável para a fase de discussão
- Feedback tátil com CoreHaptics
- Tela de instruções acessível

## Tecnologias utilizadas 🛠

- **Linguagem:** Swift
- **Interface e ciclo de vida:** SwiftUI
- **Feedback tátil:** CoreHaptics
- **Testes:** XCTest e XCUITest

## Como executar e testar

### No Xcode (app e testes)
1. Abra `OutOfPlace.xcodeproj`.
2. Selecione o esquema **OutOfPlace** e um simulador de iPhone.
3. Execute o app (`⌘R`) ou rode os testes (`⌘U`).

### Via terminal
```bash
./Tests/run-tests.sh
```
Mais detalhes sobre a cobertura em [Tests/README.md](Tests/README.md).

### No Swift Playgrounds
Abra `OutOfPlace.swiftpm` diretamente no Swift Playgrounds (macOS ou iPadOS).

## Decisão técnica, alternativas e limitações

- **Decisão:** Manter o pacote `OutOfPlace.swiftpm` intacto para compatibilidade com o Swift Playgrounds e adicionar um `OutOfPlace.xcodeproj` que referencia os mesmos arquivos-fonte para habilitar `XCTest` e `XCUITest`.
- **Alternativas consideradas:** Migrar tudo para um projeto Xcode tradicional (quebraria a abertura direta no Swift Playgrounds) ou duplicar os arquivos no target de testes (geraria divergência de código).
- **Limitações conhecidas:** Os testes de interface dependem de um simulador iOS disponível no Xcode; em ambientes sem simulador configurado, apenas a compilação e os testes unitários podem ser executados.
